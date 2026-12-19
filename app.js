// فسّطني — mobile-first SPA (Arabic RTL) for the rental MVP.
const S = { boot: null, me: null, route: 'home', filters: {}, items: [] };
const $ = (sel, el = document) => el.querySelector(sel);
const view = () => $('#view');
const esc = (s) => String(s ?? '').replace(/[&<>"']/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));
const money = (n) => Number(n || 0).toLocaleString('ar-EG');

function formatArabicDate(value) {
  if (!value) return '—';
  const [y, m, d] = String(value).split('-').map(Number);
  const date = new Date(y, m - 1, d, 12);
  return new Intl.DateTimeFormat('ar-EG', { day: 'numeric', month: 'long', year: 'numeric' }).format(date);
}
function localISO(date) {
  const y = date.getFullYear();
  const m = String(date.getMonth() + 1).padStart(2, '0');
  const d = String(date.getDate()).padStart(2, '0');
  return `${y}-${m}-${d}`;
}
function rentalDays(start, end) {
  const a = new Date(`${start}T12:00:00`);
  const b = new Date(`${end}T12:00:00`);
  return Math.round((b - a) / 86400000) + 1;
}

async function api(path, opts = {}) {
  const r = await fetch('api' + path, {
    method: opts.method || (opts.body ? 'POST' : 'GET'),
    headers: { 'Content-Type': 'application/json' },
    body: opts.body ? JSON.stringify(opts.body) : undefined,
  });
  const data = await r.json().catch(() => ({}));
  if (!r.ok) throw new Error(data.error || 'حصلت مشكلة');
  return data;
}
function toast(msg) {
  const t = $('#toast'); t.textContent = msg; t.classList.add('show');
  clearTimeout(t._t); t._t = setTimeout(() => t.classList.remove('show'), 2400);
}
function cityName(id) { return (S.boot.cities.find(c => c.id === id) || {}).name_ar || ''; }
function govName(id) { return (S.boot.governorates.find(g => g.id === id) || {}).name_ar || ''; }
const typeName = { dress: 'فستان', shoe: 'حذاء', bag: 'شنطة' };
const condName = { new: 'جديد', like_new: 'زي الجديد', good: 'حالة جيدة', fair: 'مقبول' };
const statusName = { pending: 'في انتظار الموافقة', accepted: 'مقبول', rejected: 'مرفوض', cancelled_by_renter: 'ملغي', cancelled_by_owner: 'ملغي من صاحبة القطعة', completed: 'خلص', expired: 'انتهت المدة', disputed: 'متنازع عليه' };

function setNav(route) {
  document.querySelectorAll('#nav button').forEach(b => b.classList.toggle('on', b.dataset.route === route));
}
function stars(avg, count) {
  if (!avg) return `<span class="muted small">لسه مفيش تقييم</span>`;
  const full = Math.round(Number(avg));
  return `<span class="stars">${'★'.repeat(full)}${'☆'.repeat(5 - full)}</span> <span class="muted small">${Number(avg).toFixed(1)} (${count})</span>`;
}
function card(it) {
  return `<a class="card" href="#/item/${it.id}">
    <div class="thumb"><img src="${esc(it.cover || 'uploads/dress-1.svg')}" alt="">
      <span class="type-tag">${typeName[it.item_type] || ''}</span>
      <button class="fav-btn ${(S.favIds || []).includes(it.id) ? 'on' : ''}" data-id="${it.id}" title="المفضلة">${(S.favIds || []).includes(it.id) ? '♥' : '♡'}</button></div>
    <div class="body">
      <p class="name">${esc(it.title)}</p>
      <div class="meta">${esc(it.city)} · ${esc(it.governorate)}</div>
      <div class="price">${money(it.price_per_day)} ج.م <small>/ اليوم</small></div>
      <div class="card-deposit">العربون المسترد: ${money(it.deposit_amount)} ج.م</div>
    </div></a>`;
}

// ------------------------------------------------------------------ home
async function renderHome() {
  const data = await api('/items?limit=60');
  S.items = data.items;
  const featured = data.items.slice(0, 6);
  view().innerHTML = `
    <div class="searchbar" id="homeSearch">
      <span>🔍</span><input placeholder="دوري على فستان، حذاء، أو شنطة" id="qInput">
      <button class="filters-btn" id="openFilters">فلترة</button>
    </div>
    <div class="chips" id="typeChips">
      <button class="chip on" data-type="">الكل</button>
      <button class="chip" data-type="dress">فساتين</button>
      <button class="chip" data-type="shoe">أحذية</button>
      <button class="chip" data-type="bag">شنط</button>
    </div>
    <div class="chips" id="govChips">
      ${S.boot.governorates.map(g => `<button class="chip" data-gov="${g.id}">${esc(g.name_ar)}</button>`).join('')}
      <button class="chip" data-gov="">كل المحافظات</button>
    </div>
    <div class="section-title"><h2>${S.me ? 'أهلاً ' + esc(S.me.full_name.split(' ')[0]) : 'فساتين وأحذية وشنط للإيجار'}</h2>
      <span class="link" id="openFilters2">فلترة · ${data.items.length} قطعة</span></div>
    <div class="grid" id="grid">${featured.map(card).join('')}</div>
    <div class="note">كل قطعة ليها تقويم أيام محجوزة، وطلب حجز بيوصل لصاحبتها وهي اللي توافق. الدفع والتأمين والتوصيل مؤجلين في النسخة دي.</div>`;

  const of = $('#openFilters') || $('#openFilters2');
  if (of) of.onclick = () => openFilters();
  $('#homeSearch').addEventListener('click', (e) => { if (e.target.tagName !== 'INPUT' && e.target.id !== 'qInput') location.hash = '#/search'; });
  $('#qInput').addEventListener('focus', () => { location.hash = '#/search'; });
  $('#typeChips').onclick = (e) => {
    const b = e.target.closest('button'); if (!b) return;
    document.querySelectorAll('#typeChips .chip').forEach(c => c.classList.toggle('on', c === b));
    S.filters.type = b.dataset.type;
    refreshGrid();
  };
  $('#govChips').onclick = (e) => {
    const b = e.target.closest('button'); if (!b) return;
    document.querySelectorAll('#govChips .chip').forEach(c => c.classList.toggle('on', c === b));
    S.filters.gov = b.dataset.gov;
    refreshGrid();
  };
}

async function refreshGrid() {
  const p = new URLSearchParams();
  Object.entries(S.filters).forEach(([k, v]) => { if (v) p.set(k, v); });
  const data = await api('/items?' + p.toString());
  S.items = data.items;
  $('#grid').innerHTML = data.items.length ? data.items.map(card).join('') : `<div class="empty">مفيش نتايج بالفلتر ده</div>`;
}

// ------------------------------------------------------------------ search
function renderSearch() {
  view().innerHTML = `
    <div class="searchbar"><span>🔍</span><input id="sq" placeholder="اسم القطعة أو الماركة" value="${esc(S.filters.q || '')}"></div>
    <div class="section-title"><h2>البحث والفلترة</h2><button class="filters-btn" id="f2">خيارات الفلترة</button></div>
    <div class="chips">
      ${['', 'dress', 'shoe', 'bag'].map(t => `<button class="chip ${(S.filters.type || '') === t ? 'on' : ''}" data-type="${t}">${t ? typeName[t] : 'الكل'}</button>`).join('')}
    </div>
    <div class="grid" id="grid">${S.items.map(card).join('')}</div>`;
  $('#sq').addEventListener('input', debounce((e) => { S.filters.q = e.target.value; refreshGrid(); }, 300));
  $('#f2').onclick = () => openFilters();
  view().querySelectorAll('.chip').forEach(c => c.onclick = () => {
    view().querySelectorAll('.chip').forEach(x => x.classList.toggle('on', x === c));
    S.filters.type = c.dataset.type; refreshGrid();
  });
}
function debounce(fn, ms) { let t; return (...a) => { clearTimeout(t); t = setTimeout(() => fn(...a), ms); }; }

function openFilters() {
  const f = S.filters;
  const cities = S.boot.cities.filter(c => !f.gov || c.governorate_id === Number(f.gov));
  const sheet = document.createElement('div');
  sheet.className = 'sheet';
  sheet.innerHTML = `<div class="sheet-inner">
    <div class="sheet-head"><h3>فلترة</h3><button class="icon-btn" id="closeSheet">✕</button></div>
    <div class="field"><label>النوع</label><div class="row">
      <select class="input" id="fType">
        <option value="">الكل</option>
        ${Object.entries(typeName).map(([k, v]) => `<option value="${k}" ${f.type === k ? 'selected' : ''}>${v}</option>`).join('')}
      </select></div></div>
    <div class="row">
      <div class="field"><label>المحافظة</label>
        <select class="input" id="fGov"><option value="">كل المحافظات</option>
        ${S.boot.governorates.map(g => `<option value="${g.id}" ${String(f.gov) === String(g.id) ? 'selected' : ''}>${esc(g.name_ar)}</option>`).join('')}</select></div>
      <div class="field"><label>المدينة / الحي</label>
        <input class="input" id="fCityText" list="cityList" placeholder="اكتبي اسم المدينة" value="${esc((cities.find(c => String(c.id) === String(f.city)) || {}).name_ar || '')}">
        <datalist id="cityList">${cities.map(c => `<option data-id="${c.id}" value="${esc(c.name_ar)}"></option>`).join('')}</datalist>
        <input type="hidden" id="fCity" value="${esc(f.city || '')}"></div>
    </div>
    <div class="row">
      <div class="field"><label>أقل سعر لليوم</label><input class="input" id="fMin" type="number" value="${esc(f.minPrice || '')}" placeholder="0"></div>
      <div class="field"><label>أعلى سعر لليوم</label><input class="input" id="fMax" type="number" value="${esc(f.maxPrice || '')}" placeholder="5000"></div>
    </div>
    <div id="dressFields">
      <div class="field"><label>المناسبة</label>
        <select class="input" id="fOcc"><option value="">أي مناسبة</option>
        ${S.boot.occasions.map(o => `<option value="${o.id}" ${String(f.occasion) === String(o.id) ? 'selected' : ''}>${esc(o.name_ar)}</option>`).join('')}</select></div>
      <div class="field"><label>مقاس الوسط (سم)</label><input class="input" id="fSize" type="number" value="${esc(f.size || '')}" placeholder="مثال 76"></div>
      <div class="switch" style="margin-bottom:14px"><span>فساتين محتشمة بس</span>
        <input type="checkbox" id="fModest" ${f.modest ? 'checked' : ''}></div>
    </div>
    <div id="shoeFields" class="hidden">
      <div class="row">
        <div class="field"><label>مقاس الحذاء (EU)</label><input class="input" id="fShoeSize" type="number" step="0.5" value="${esc(f.shoe_size || '')}" placeholder="38"></div>
        <div class="field"><label>نوع الكعب</label><select class="input" id="fHeel">
          <option value="">أي نوع</option>
          ${Object.entries({ flat: 'مسطح', block: 'بلوك', stiletto: 'ستيليتو', wedge: 'وِدج', platform: 'بلاتفورم', kitten: 'كتن' }).map(([k, v]) => `<option value="${k}" ${f.heel_type === k ? 'selected' : ''}>${v}</option>`).join('')}
        </select></div>
      </div>
    </div>
    <div id="bagFields" class="hidden">
      <div class="row">
        <div class="field"><label>حجم الشنطة</label><select class="input" id="fBagSize">
          <option value="">أي حجم</option>
          ${Object.entries({ mini: 'ميني', small: 'صغيرة', medium: 'متوسطة', large: 'كبيرة', extra_large: 'كبيرة جدًا' }).map(([k, v]) => `<option value="${k}" ${f.bag_size === k ? 'selected' : ''}>${v}</option>`).join('')}
        </select></div>
        <div class="field"><label>الخامة</label><select class="input" id="fMaterial">
          <option value="">أي خامة</option>
          ${Object.entries({ leather: 'جلد طبيعي', faux_leather: 'جلد صناعي', suede: 'شامواه', fabric: 'قماش', satin: 'ساتان', straw: 'قش', metal: 'معدن', other: 'أخرى' }).map(([k, v]) => `<option value="${k}" ${f.material === k ? 'selected' : ''}>${v}</option>`).join('')}
        </select></div>
      </div>
    </div>
    <div class="field"><label>متاح يوم</label><input class="input" id="fDate" type="date" value="${esc(f.date || '')}"></div>
    <div class="row"><button class="btn ghost" id="resetF">مسح</button><button class="btn" id="applyF">اعرضي النتايج</button></div>
  </div>`;
  document.body.appendChild(sheet);
  const close = () => sheet.remove();
  $('#closeSheet', sheet).onclick = close;
  sheet.onclick = (e) => { if (e.target === sheet) close(); };
  $('#fGov', sheet).onchange = (e) => { S.filters.gov = e.target.value; S.filters.city = ''; close(); openFilters(); };
  const syncType = () => {
    const t = $('#fType', sheet).value;
    $('#dressFields', sheet).classList.toggle('hidden', !!t && t !== 'dress');
    $('#shoeFields', sheet).classList.toggle('hidden', t !== 'shoe');
    $('#bagFields', sheet).classList.toggle('hidden', t !== 'bag');
  };
  $('#fType', sheet).onchange = syncType;
  syncType();
  $('#applyF', sheet).onclick = () => {
    const type = $('#fType', sheet).value;
    const typed = $('#fCityText', sheet).value.trim();
    const cityMatch = cities.find(c => c.name_ar === typed);
    $('#fCity', sheet).value = cityMatch ? cityMatch.id : '';
    Object.assign(S.filters, {
      type, gov: $('#fGov', sheet).value, city: $('#fCity', sheet).value,
      minPrice: $('#fMin', sheet).value, maxPrice: $('#fMax', sheet).value,
      date: $('#fDate', sheet).value,
      occasion: type === 'dress' ? $('#fOcc', sheet).value : '',
      size: type === 'dress' ? $('#fSize', sheet).value : '',
      modest: type === 'dress' && $('#fModest', sheet).checked ? '1' : '',
      shoe_size: type === 'shoe' ? $('#fShoeSize', sheet).value : '',
      heel_type: type === 'shoe' ? $('#fHeel', sheet).value : '',
      bag_size: type === 'bag' ? $('#fBagSize', sheet).value : '',
      material: type === 'bag' ? $('#fMaterial', sheet).value : '',
    });
    close(); location.hash = '#/search';
    if (S.route === 'search') refreshGrid();
  };
  $('#resetF', sheet).onclick = () => { S.filters = {}; close(); location.hash = '#/search'; setTimeout(refreshGrid, 30); };
}

// ------------------------------------------------------------------ item detail
async function renderItem(id) {
  const d = await api('/items/' + id);
  const it = d.item;
  const booked = new Set(d.bookedDays);
  const blocked = new Set(d.ownerBlockedDays || []);
  const days = [];
  const base = new Date(); base.setHours(0, 0, 0, 0);
  const offset = (base.getDay() + 1) % 7; // الأسبوع يبدأ بالسبت
  for (let i = 0; i < offset; i++) days.push({ blank: true });
  for (let i = 0; i < 28; i++) {
    const dt = new Date(base.getFullYear(), base.getMonth(), base.getDate() + i);
    const iso = `${dt.getFullYear()}-${String(dt.getMonth() + 1).padStart(2, '0')}-${String(dt.getDate()).padStart(2, '0')}`;
    days.push({ iso, n: dt.getDate(), booked: booked.has(iso) && !blocked.has(iso), blocked: blocked.has(iso) });
  }
  const specs = [];
  if (it.item_type === 'dress') {
    specs.push(['الصدر', it.bust_cm + ' سم'], ['الوسط', it.waist_cm + ' سم'], ['الطول', it.length_cm + ' سم'],
      ['محتشم', it.is_modest ? 'أيوه' : 'لأ'], ['التعديل', it.alteration_allowed ? 'مسموح' : 'غير مسموح']);
  } else if (it.item_type === 'shoe') {
    specs.push(['المقاس', it.shoe_size], ['نوع الكعب', ({ flat: 'مسطح', block: 'بلوك', stiletto: 'ستيليتو', wedge: 'وِدج', platform: 'بلاتفورم', kitten: 'كتن' })[it.heel_type] || it.heel_type],
      ['ارتفاع الكعب', it.heel_height_cm + ' سم'], ['حالة النعل', ({ new: 'جديد', good: 'جيد', worn: 'مستعمل', resoled: 'اتغير' })[it.sole_condition] || it.sole_condition]);
  } else {
    specs.push(['المقاس', ({ mini: 'ميني', small: 'صغيرة', medium: 'متوسطة', large: 'كبيرة', extra_large: 'كبيرة جدًا' })[it.bag_size] || it.bag_size],
      ['الخامة', ({ leather: 'جلد طبيعي', faux_leather: 'جلد صناعي', suede: 'شامواه', fabric: 'قماش', satin: 'ساتان', straw: 'قش', metal: 'معدن', other: 'أخرى' })[it.bag_material] || it.bag_material]);
  }
  specs.push(['الحالة', condName[it.condition] || it.condition], ['العربون', money(it.deposit_amount) + ' ج.م']);

  view().innerHTML = `
    <div class="detail-hero"><div class="gallery">${d.photos.map(p => `<img src="${esc(p)}" alt="">`).join('')}</div></div>
    <div class="detail-body">
      <span class="pill">${typeName[it.item_type]}</span>${d.occasions.map(o => `<span class="pill">${esc(o)}</span>`).join('')}
      <h1 class="detail-title">${esc(it.title)}</h1>
      <div class="meta muted small">${esc(it.city)} · ${esc(it.governorate)} ${it.brand ? '· ' + esc(it.brand) : ''}</div>
      <div class="price-line"><span class="big">${money(it.price_per_day)} ج.م</span><span class="muted">لليوم</span></div>
      <div class="detail-deposit"><span>العربون المسترد</span><strong>${money(it.deposit_amount)} ج.م</strong></div>
      <div class="spec-grid">${specs.map(([k, v]) => `<div class="spec"><div class="k">${k}</div><div class="v">${esc(v)}</div></div>`).join('')}</div>
      <a class="owner" href="#/owner/${it.owner_id}" style="color:inherit">
        <div class="avatar">${esc(it.owner_name[0] || '؟')}</div>
        <div style="flex:1">
          <div style="font-weight:700">${esc(it.owner_name)}</div>
          <div>${stars(it.rating_as_owner_avg, it.rating_as_owner_count)}</div>
        </div>
        <button class="icon-btn" id="reportBtn" title="بلاغ">⚠️</button>
      </a>
      <div class="section-title"><h2>أيام الحجز</h2><span class="muted small">${d.isOwner ? 'دوسي على أي يوم تقفلية أو تفتحية' : 'الأيام المشطوبة محجوزة'}</span></div>
      <div class="cal-head">${['س', 'ح', 'ن', 'ث', 'ر', 'خ', 'ج'].map(x => `<span>${x}</span>`).join('')}</div>
      <div class="cal" id="calGrid">${days.map(x => x.blank ? '<div></div>' : `<div class="d ${x.blocked ? 'blocked' : x.booked ? 'booked' : 'free'}" data-day="${x.iso}">${x.n}</div>`).join('')}</div>
      ${d.isOwner ? `<div class="legend small muted"><span><i class="dot booked"></i> محجوز</span><span><i class="dot blocked"></i> مقفول منك</span><span><i class="dot free"></i> متاح</span></div>` : ''}
      <div class="hr"></div>
      ${d.isOwner ? `<button class="btn soft" id="manageItem">إدارة القطعة (قفل أيام)</button>` :
      `<div class="item-actions"><button class="btn green" id="waBtn">واتساب</button></div>
       <div class="sticky-booking" id="stickyBooking">
         <div class="sticky-price"><strong>${money(it.price_per_day)} ج.م</strong><span>لليوم · عربون ${money(it.deposit_amount)} ج.م</span></div>
         <button class="btn" id="bookBtn">اطلبي حجز</button>
       </div>`}
      <div class="section-title"><h2>تقييمات (${d.reviews.length})</h2></div>
      ${d.reviews.length ? d.reviews.map(r => `<div class="booking"><div style="flex:1"><div>${'★'.repeat(r.rating)} <b>${esc(r.author)}</b></div><div class="small muted">${esc(r.comment || '')}</div></div></div>`).join('') : '<div class="empty">لسه مفيش تقييمات</div>'}
      <div class="note">الدفع داخل التطبيق والتأمين والتوصيل مؤجلين. الاتفاق بيتم مع صاحبة القطعة عبر واتساب.</div>
    </div>`;
  $('#reportBtn').onclick = () => openReport(it.id);
  if (d.isOwner) {
    $('#manageItem').onclick = () => openBlock(it.id);
    $('#calGrid').onclick = async (ev) => {
      const cell = ev.target.closest('.d[data-day]');
      if (!cell) return;
      const day = cell.dataset.day;
      if (cell.classList.contains('booked')) return toast('اليوم ده محجوز عندك، مش هينفع تقفلية');
      const isBlocked = cell.classList.contains('blocked');
      cell.style.opacity = .45;
      try {
        if (isBlocked) await api(`/items/${it.id}/blocks`, { method: 'DELETE', body: { start: day, end: day } });
        else await api(`/items/${it.id}/blocks`, { body: { start: day, end: day } });
        toast(isBlocked ? 'اليوم اتفتح ✓' : 'اليوم اتقفل ✓');
        renderItem(it.id);
      } catch (e) { cell.style.opacity = 1; toast(e.message); }
    };
  }
  else {
    $('#bookBtn').onclick = () => openBooking(it, d.bookedDays || [], d.ownerBlockedDays || []);
    $('#waBtn').onclick = () => {
      api('/contact-events', { body: { item_id: it.id, channel: 'whatsapp' } }).catch(() => {});
      const num = (it.owner_whatsapp || '').replace('+', '');
      window.open(`https://wa.me/${num}?text=${encodeURIComponent('السلام عليكم، مهتمة أستأجر «' + it.title + '» من فسّطني')}`, '_blank');
    };
  }
}

function openBooking(it, bookedDays = [], blockedDays = []) {
  const sheet = document.createElement('div');
  sheet.className = 'sheet';
  const booked = new Set(bookedDays);
  const blocked = new Set(blockedDays);
  const todayDate = new Date(); todayDate.setHours(0, 0, 0, 0);
  const todayISO = localISO(todayDate);
  const cleaningFee = Number(it.cleaning_fee || 0);
  const dailyPrice = Number(it.price_per_day || 0);
  const deposit = Number(it.deposit_amount || 0);
  sheet.innerHTML = `
    <div class="sheet-inner booking-sheet">
      <div class="sheet-head"><h3>طلب حجز — ${esc(it.title)}</h3><button class="icon-btn" id="x">✕</button></div>
      <div class="row">
        <div class="field"><label>من يوم</label><input class="input" type="date" id="bd1" min="${todayISO}"><div class="date-ar" id="bd1Ar">اختاري تاريخ البداية</div></div>
        <div class="field"><label>لغاية يوم</label><input class="input" type="date" id="bd2" min="${todayISO}" disabled><div class="date-ar" id="bd2Ar">اختاري تاريخ النهاية</div></div>
      </div>
      <div class="note" id="dateError">اختاري فترة متاحة. الأيام المحجوزة أو المقفولة غير متاحة للحجز.</div>
      <div class="field"><label>ملاحظة لصاحبة القطعة</label><textarea class="input" id="bnote" rows="3" placeholder="مثال: محتاجاه لخطوبتي يوم الجمعة"></textarea></div>
      <div class="booking-summary">
        <h3>ملخص الحجز</h3>
        <div class="summary-row"><span>مدة الإيجار</span><strong id="sumDays">—</strong></div>
        <div class="summary-row"><span>الإيجار</span><strong id="sumRent">—</strong></div>
        <div class="summary-row"><span>رسوم التنظيف</span><strong>${money(cleaningFee)} ج.م</strong></div>
        <div class="summary-row"><span>العربون المسترد</span><strong>${money(deposit)} ج.م</strong></div>
        <div class="summary-row total"><span>إجمالي الإيجار والرسوم</span><strong id="sumBase">—</strong></div>
        <div class="summary-row grand-total"><span>إجمالي المبلغ المطلوب</span><strong id="sumTotal">—</strong></div>
        <div class="refund-note">العربون مبلغ تأميني مسترد بعد إعادة القطعة وفحصها. يُرد إذا لم توجد تلفيات أو مستحقات، ويُحدد موعد الرد مع صاحبة القطعة قبل تأكيد الاتفاق.</div>
      </div>
      <div class="booking-policies">
        <h3>سياسات الحجز</h3>
        <div class="policy-row"><strong>الإلغاء</strong><p>يمكنك طلب الإلغاء قبل قبول الحجز. بعد القبول تواصلي مع صاحبة القطعة للاتفاق على الإلغاء.</p></div>
        <div class="policy-row"><strong>التلفيات</strong><p>في حالة تلف القطعة، يتم توثيق التلف وتحديد تكلفة الإصلاح أو التعويض بالاتفاق بين الطرفين.</p></div>
        <div class="policy-row"><strong>التأخير في الإرجاع</strong><p>يجب إعادة القطعة في الموعد المتفق عليه. أي رسوم تأخير يجب الاتفاق عليها مسبقًا مع صاحبة القطعة.</p></div>
      </div>
      <label class="terms-check">
        <input type="checkbox" id="termsAccepted">
        <span>أوافق على سياسات الحجز والإلغاء والتلف والتأخير، وأفهم أن العربون مبلغ تأميني مسترد وفق شروط الاسترداد الموضحة.</span>
      </label>
      <button class="btn" id="sendBooking" disabled>ابعتي الطلب</button>
    </div>`;
  document.body.appendChild(sheet);
  const $s = (id) => $('#' + id, sheet);
  const close = () => sheet.remove();
  $s('x').onclick = close;
  const startInput = $s('bd1'), endInput = $s('bd2'), errorBox = $s('dateError'), sendBtn = $s('sendBooking'), terms = $s('termsAccepted');
  let validDates = false;
  const isUnavailable = (dateISO) => booked.has(dateISO) || blocked.has(dateISO);
  function checkRange(start, end) {
    if (!start || !end || end < start) return false;
    const current = new Date(`${start}T12:00:00`);
    const last = new Date(`${end}T12:00:00`);
    while (current <= last) {
      if (isUnavailable(localISO(current))) return false;
      current.setDate(current.getDate() + 1);
    }
    return true;
  }
  function updateSummary() {
    const start = startInput.value, end = endInput.value;
    validDates = false;
    $s('sumDays').textContent = '—'; $s('sumRent').textContent = '—';
    $s('sumBase').textContent = '—'; $s('sumTotal').textContent = '—';
    $s('bd1Ar').textContent = start ? formatArabicDate(start) : 'اختاري تاريخ البداية';
    $s('bd2Ar').textContent = end ? formatArabicDate(end) : 'اختاري تاريخ النهاية';
    if (start) { endInput.disabled = false; endInput.min = start; } else { endInput.disabled = true; endInput.value = ''; }
    if (!start || !end) { sendBtn.disabled = true; return; }
    if (end < start) { errorBox.textContent = 'تاريخ النهاية لازم يكون بعد البداية أو نفس اليوم.'; sendBtn.disabled = true; return; }
    if (!checkRange(start, end)) { errorBox.textContent = 'الفترة المختارة فيها يوم محجوز أو مقفول. اختاري فترة أخرى.'; sendBtn.disabled = true; return; }
    const days = rentalDays(start, end);
    const rent = days * dailyPrice;
    const baseTotal = rent + cleaningFee;
    const grandTotal = baseTotal + deposit;
    $s('sumDays').textContent = `${money(days)} يوم`;
    $s('sumRent').textContent = `${money(rent)} ج.م (${money(dailyPrice)} × ${money(days)})`;
    $s('sumBase').textContent = `${money(baseTotal)} ج.م`;
    $s('sumTotal').textContent = `${money(grandTotal)} ج.م`;
    errorBox.textContent = `الفترة متاحة: ${formatArabicDate(start)} إلى ${formatArabicDate(end)}`;
    validDates = true;
    sendBtn.disabled = !terms.checked;
  }
  startInput.addEventListener('change', () => {
    const value = startInput.value;
    if (value && value < todayISO) { startInput.value = ''; toast('لا يمكن اختيار تاريخ سابق'); }
    else if (value && isUnavailable(value)) { startInput.value = ''; toast('اليوم ده محجوز أو مقفول'); }
    endInput.value = '';
    updateSummary();
  });
  endInput.addEventListener('change', () => {
    const value = endInput.value;
    if (value && isUnavailable(value)) { endInput.value = ''; toast('اليوم ده محجوز أو مقفول'); }
    updateSummary();
  });
  terms.addEventListener('change', updateSummary);
  updateSummary();
  sendBtn.onclick = async () => {
    if (!validDates) return toast('اختاري فترة متاحة أولًا');
    if (!terms.checked) return toast('لازم توافقي على سياسات الحجز');
    sendBtn.disabled = true; sendBtn.textContent = 'جاري إرسال الطلب...';
    try {
      const r = await api('/bookings', { body: { item_id: it.id, start_date: startInput.value, end_date: endInput.value, note: $s('bnote').value, terms_accepted: true } });
      close();
      toast('الطلب اتبعت لصاحبة القطعة ✓ إجمالي المبلغ ' + money(r.total_due) + ' ج.م');
    } catch (e) {
      sendBtn.disabled = false; sendBtn.textContent = 'ابعتي الطلب'; toast(e.message);
    }
  };
}

function openBlock(itemId) {
  const sheet = document.createElement('div');
  sheet.className = 'sheet';
  sheet.innerHTML = `<div class="sheet-inner">
    <div class="sheet-head"><h3>اقفلي أيام</h3><button class="icon-btn" id="x">✕</button></div>
    <div class="row"><div class="field"><label>من</label><input class="input" type="date" id="s1"></div>
    <div class="field"><label>لـ</label><input class="input" type="date" id="s2"></div></div>
    <button class="btn" id="save">اقفلي الأيام</button></div>`;
  document.body.appendChild(sheet);
  $('#x', sheet).onclick = () => sheet.remove();
  $('#save', sheet).onclick = async () => {
    try { await api(`/items/${itemId}/blocks`, { body: { start: $('#s1', sheet).value, end: $('#s2', sheet).value } }); sheet.remove(); toast('الأيام اتقفلت'); renderItem(itemId); }
    catch (e) { toast(e.message); }
  };
}

function openReport(itemId) {
  const sheet = document.createElement('div');
  sheet.className = 'sheet';
  sheet.innerHTML = `<div class="sheet-inner">
    <div class="sheet-head"><h3>بلاغ عن القطعة</h3><button class="icon-btn" id="x">✕</button></div>
    <div class="field"><label>السبب</label><select class="input" id="reason">
      <option value="fake_listing">إعلان وهمي</option><option value="inappropriate_photos">صور غير مناسبة</option>
      <option value="scam">محاولة نصب</option><option value="damaged_item">القطعة تالفة</option>
      <option value="no_show">محدش رد / مجاش</option><option value="other">حاجة تانية</option></select></div>
    <div class="field"><label>تفاصيل</label><textarea class="input" id="det" rows="3"></textarea></div>
    <button class="btn" id="send">ابعتي البلاغ</button></div>`;
  document.body.appendChild(sheet);
  $('#x', sheet).onclick = () => sheet.remove();
  $('#send', sheet).onclick = async () => {
    try { await api('/reports', { body: { target_item_id: itemId, reason: $('#reason', sheet).value, details: $('#det', sheet).value } }); sheet.remove(); toast('البلاغ وصل، شكرًا'); }
    catch (e) { toast(e.message); }
  };
}

// ------------------------------------------------------------------ add item
function renderAdd() {
  if (!S.me) return renderLogin('عشان تضيفي قطعة محتاجة تسجلي دخول');
  const opts = (obj) => Object.entries(obj).map(([k, v]) => `<option value="${k}">${v}</option>`).join('');
  view().innerHTML = `
    <div class="section-title"><h2>أضيفي قطعة للإيجار</h2><span class="muted small">دقيقة واحدة</span></div>
    <div class="field"><label>نوع القطعة</label><div class="tabs" id="typeTabs">
      <button class="on" data-t="dress">فستان</button><button data-t="shoe">حذاء</button><button data-t="bag">شنطة</button></div></div>
    <div class="field"><label>اسم القطعة</label><input class="input" id="title" placeholder="مثال: فستان سواريه أوف شولدر"></div>
    <div class="field"><label>وصف قصير</label><textarea class="input" id="desc" rows="2" placeholder="الحالة، التفاصيل المهمة"></textarea></div>
    <div class="row">
      <div class="field"><label>سعر الإيجار لليوم (ج.م)</label><input class="input" id="price" type="number" inputmode="numeric" placeholder="500"></div>
      <div class="field"><label>العربون (ج.م)</label><input class="input" id="deposit" type="number" inputmode="numeric" placeholder="1000"></div>
    </div>
    <div class="row">
      <div class="field"><label>الحالة</label><select class="input" id="condition">${opts(condName)}</select></div>
      <div class="field"><label>اللون</label><input class="input" id="color" placeholder="نبيتي"></div>
    </div>
    <div class="row">
      <div class="field"><label>الماركة (اختياري)</label><input class="input" id="brand" placeholder="La Reina"></div>
      <div class="field"><label>المدينة / الحي</label><select class="input" id="city">
        ${S.boot.governorates.map(g => `<optgroup label="${esc(g.name_ar)}">${S.boot.cities.filter(c => c.governorate_id === g.id).map(c => `<option value="${c.id}">${esc(c.name_ar)}</option>`).join('')}</optgroup>`).join('')}
      </select></div>
    </div>
    <div id="typeFields"></div>
    <div class="field"><label>الصور (من 3 لـ 6)</label>
      <div class="photo-pick" id="photoGrid">
        ${[0, 1, 2, 3, 4, 5].map(i => `<label class="slot" data-i="${i}">＋<input type="file" accept="image/*" hidden></label>`).join('')}
      </div>
      <div class="hint">أول صورة هي اللي بتظهر في البحث</div></div>
    <div class="switch" style="margin-bottom:12px"><span>الاستلام من عندي</span><input type="checkbox" id="pickup" checked></div>
    <div class="switch" style="margin-bottom:16px"><span>موافقة على التوصيل</span><input type="checkbox" id="delivery"></div>
    <button class="btn" id="saveItem">انشري القطعة</button>`;

  let type = 'dress';
  const photos = [];
  const typeFields = () => {
    if (type === 'dress') {
      $('#typeFields').innerHTML = `
        <div class="row"><div class="field"><label>الصدر (سم)</label><input class="input" id="bust" type="number" placeholder="88"></div>
        <div class="field"><label>الوسط (سم)</label><input class="input" id="waist" type="number" placeholder="70"></div></div>
        <div class="row"><div class="field"><label>الطول (سم)</label><input class="input" id="len" type="number" placeholder="150"></div>
        <div class="field"><label>المقاس (اختياري)</label><input class="input" id="sizeLabel" placeholder="M"></div></div>
        <div class="field"><label>المناسبة</label><select class="input" id="occasions" multiple size="4">
          ${S.boot.occasions.map(o => `<option value="${o.id}">${esc(o.name_ar)}</option>`).join('')}</select></div>
        <div class="switch" style="margin-bottom:10px"><span>محتشم</span><input type="checkbox" id="modest"></div>
        <div class="switch" style="margin-bottom:14px"><span>التعديل مسموح</span><input type="checkbox" id="alter"></div>`;
    } else if (type === 'shoe') {
      $('#typeFields').innerHTML = `
        <div class="row"><div class="field"><label>المقاس (EU)</label><input class="input" id="shoeSize" type="number" step="0.5" placeholder="38"></div>
        <div class="field"><label>نوع الكعب</label><select class="input" id="heel">${opts({ flat: 'مسطح', block: 'بلوك', stiletto: 'ستيليتو', wedge: 'وِدج', platform: 'بلاتفورم', kitten: 'كتن' })}</select></div></div>
        <div class="row"><div class="field"><label>ارتفاع الكعب (سم)</label><input class="input" id="heelH" type="number" step="0.5" placeholder="9"></div>
        <div class="field"><label>حالة النعل</label><select class="input" id="sole">${opts({ new: 'جديد', good: 'جيد', worn: 'مستعمل', resoled: 'اتغير' })}</select></div></div>`;
    } else {
      $('#typeFields').innerHTML = `
        <div class="row"><div class="field"><label>المقاس</label><select class="input" id="bagSize">${opts({ mini: 'ميني', small: 'صغيرة', medium: 'متوسطة', large: 'كبيرة', extra_large: 'كبيرة جدًا' })}</select></div>
        <div class="field"><label>الخامة</label><select class="input" id="material">${opts({ leather: 'جلد طبيعي', faux_leather: 'جلد صناعي', suede: 'شامواه', fabric: 'قماش', satin: 'ساتان', straw: 'قش', metal: 'معدن', other: 'أخرى' })}</select></div></div>
        <div class="row"><div class="field"><label>العرض (سم)</label><input class="input" id="w" type="number" placeholder="30"></div>
        <div class="field"><label>الارتفاع (سم)</label><input class="input" id="h" type="number" placeholder="22"></div></div>
        <div class="row"><div class="field"><label>العمق (سم)</label><input class="input" id="dep" type="number" placeholder="12"></div>
        <div class="field"><label>حالة الأحزمة</label><select class="input" id="strap">${opts({ not_applicable: 'مفيش', new: 'جديد', good: 'جيد', worn: 'مستعمل' })}</select></div></div>
        <div class="field"><label>حالة السحاب</label><select class="input" id="zip">${opts({ not_applicable: 'مفيش', new: 'جديد', good: 'جيد', worn: 'مستعمل' })}</select></div>`;
    }
  };
  typeFields();
  $('#typeTabs').onclick = (e) => {
    const b = e.target.closest('button'); if (!b) return;
    type = b.dataset.t;
    document.querySelectorAll('#typeTabs button').forEach(x => x.classList.toggle('on', x === b));
    typeFields();
  };
  $('#photoGrid').addEventListener('change', (e) => {
    const input = e.target; const slot = input.closest('.slot'); const i = Number(slot.dataset.i);
    const file = input.files[0]; if (!file) return;
    const reader = new FileReader();
    reader.onload = () => {
      photos[i] = reader.result;
      slot.innerHTML = `<img src="${reader.result}" alt="">`;
      slot.classList.add('filled');
      const next = document.querySelector(`#photoGrid .slot[data-i="${i + 1}"]`);
      if (next && !next.classList.contains('filled')) next.click();
    };
    reader.readAsDataURL(file);
  });

  $('#saveItem').onclick = async () => {
    const list = photos.filter(Boolean);
    if (list.length < 3) return toast('لازم 3 صور على الأقل');
    const body = {
      item_type: type, title: $('#title').value, description: $('#desc').value,
      price_per_day: $('#price').value, deposit_amount: $('#deposit').value,
      condition: $('#condition').value, color: $('#color').value, brand: $('#brand').value,
      city_id: $('#city').value, photos: list,
      allows_pickup: $('#pickup').checked, allows_delivery: $('#delivery').checked,
    };
    if (type === 'dress') Object.assign(body, {
      bust_cm: $('#bust').value, waist_cm: $('#waist').value, length_cm: $('#len').value,
      size_label: $('#sizeLabel').value, is_modest: $('#modest').checked, alteration_allowed: $('#alter').checked,
      occasion_ids: [...$('#occasions').selectedOptions].map(o => o.value),
    });
    if (type === 'shoe') Object.assign(body, {
      shoe_size: $('#shoeSize').value, heel_type: $('#heel').value,
      heel_height_cm: $('#heelH').value, sole_condition: $('#sole').value,
    });
    if (type === 'bag') Object.assign(body, {
      bag_size: $('#bagSize').value, material: $('#material').value,
      width_cm: $('#w').value, height_cm: $('#h').value, depth_cm: $('#dep').value,
      strap_condition: $('#strap').value, zipper_condition: $('#zip').value,
    });
    try { const r = await api('/items', { body }); toast('القطعة اتنشرت ✓'); location.hash = '#/item/' + r.id; }
    catch (e) { toast(e.message); }
  };
}

// ------------------------------------------------------------------ bookings
async function renderBookings() {
  if (!S.me) return renderLogin('سجلي دخول عشان تشوفي حجوزاتك');
  const [incoming, outgoing] = await Promise.all([api('/bookings?role=owner'), api('/bookings?role=renter')]);
  const row = (b, side) => {
    const actions = [];
    if (side === 'owner' && b.status === 'pending') actions.push(`<button class="btn small" data-act="accept" data-id="${b.id}">موافقة</button><button class="btn small danger" data-act="reject" data-id="${b.id}">رفض</button>`);
    if (side === 'owner' && b.status === 'accepted') actions.push(`<button class="btn small soft" data-act="complete" data-id="${b.id}">خلص الإيجار</button>`);
    if (b.status === 'accepted') actions.push(`<button class="btn small danger" data-act="cancel" data-id="${b.id}">إلغاء</button>`);
    if (b.status === 'completed' && side === 'renter' && !b.renter_reviewed) actions.push(`<button class="btn small ghost" data-act="review" data-id="${b.id}">قيّمي</button>`);
    return `<div class="booking"><img src="${esc(b.cover)}" alt="">
      <div class="info">
        <div style="font-weight:700">${esc(b.title)}</div>
        <div class="small muted">${formatArabicDate(b.start_date)} → ${formatArabicDate(b.end_date)} · ${money(b.rental_days)} يوم</div>
        <div class="small muted">${side === 'owner' ? 'من: ' + esc(b.renter_name) : 'صاحبتها: ' + esc(b.owner_name)}</div>
        <div class="small" style="margin-top:4px"><b>${money(b.total_price)} ج.م</b> + عربون ${money(b.deposit_amount)}</div>
        <div style="margin-top:6px"><span class="status ${b.status}">${statusName[b.status] || b.status}</span></div>
        ${b.status === 'completed' && side === 'renter' && !b.renter_reviewed ? `<div class="small muted" style="margin-top:6px">الإيجار خلص، تقدري تقيّمي التجربة دلوقتي.</div>` : ''}
        <div style="display:flex;gap:6px;margin-top:8px;flex-wrap:wrap">${actions.join('')}</div>
      </div></div>`;
  };
  view().innerHTML = `
    <div class="section-title"><h2>حجوزاتي</h2></div>
    <div class="help-card" style="margin-bottom:12px"><p>التقييم بيتاح بعد ما الإيجار يخلص بس. لما الإيجار يكتمل ويأتكد، هيظهر زرار «قيّمي» للحجز.</p></div>
    <div class="tabs" id="bt"><button class="on" data-t="in">طلبات جاية (${incoming.bookings.length})</button>
      <button data-t="out">حجوزاتي أنا (${outgoing.bookings.length})</button></div>
    <div class="list" id="blist">${incoming.bookings.map(b => row(b, 'owner')).join('') || '<div class="empty">مفيش طلبات جاية</div>'}</div>`;
  const show = (which) => {
    const list = which === 'in' ? incoming.bookings : outgoing.bookings;
    const side = which === 'in' ? 'owner' : 'renter';
    $('#blist').innerHTML = list.length ? list.map(b => row(b, side)).join('') : `<div class="empty">مفيش حجوزات هنا</div>`;
  };
  $('#bt').onclick = (e) => {
    const b = e.target.closest('button'); if (!b) return;
    document.querySelectorAll('#bt button').forEach(x => x.classList.toggle('on', x === b));
    show(b.dataset.t);
  };
  $('#blist').addEventListener('click', async (e) => {
    const btn = e.target.closest('button[data-act]'); if (!btn) return;
    const act = btn.dataset.act, id = btn.dataset.id;
    if (act === 'review') return openReview(id);
    try { await api(`/bookings/${id}/${act}`, { body: {} }); toast('تم'); renderBookings(); }
    catch (err) { toast(err.message); }
  });
}

function openReview(bookingId) {
  const sheet = document.createElement('div');
  sheet.className = 'sheet';
  sheet.innerHTML = `<div class="sheet-inner">
    <div class="sheet-head"><h3>تقييم الإيجار</h3><button class="icon-btn" id="x">✕</button></div>
    <div class="field"><label>التقييم</label><div class="stars-input" id="sr">${[1, 2, 3, 4, 5].map(i => `<span data-v="${i}">★</span>`).join('')}</div></div>
    <div class="field"><label>تعليق</label><textarea class="input" id="cm" rows="3" placeholder="كانت القطعة زي الوصف؟ التعامل؟"></textarea></div>
    <button class="btn" id="send">ابعتي التقييم</button></div>`;
  document.body.appendChild(sheet);
  let rating = 5;
  const paint = () => sheet.querySelectorAll('#sr span').forEach(s => s.classList.toggle('on', Number(s.dataset.v) <= rating));
  paint();
  $('#sr', sheet).onclick = (e) => { const s = e.target.closest('span'); if (s) { rating = Number(s.dataset.v); paint(); } };
  $('#x', sheet).onclick = () => sheet.remove();
  $('#send', sheet).onclick = async () => {
    try { await api('/reviews', { body: { booking_id: bookingId, rating, comment: $('#cm', sheet).value } }); sheet.remove(); toast('شكرًا على التقييم'); renderBookings(); }
    catch (e) { toast(e.message); }
  };
}

// ------------------------------------------------------------------ profile
async function renderProfile() {
  if (!S.me) return renderLogin();
  const d = await api('/profile');
  view().innerHTML = `
    <div class="owner" style="margin-top:0">
      <div class="avatar" style="width:56px;height:56px;font-size:22px">${esc(d.user.full_name[0])}</div>
      <div style="flex:1">
        <div style="font-weight:800;font-size:17px">${esc(d.user.full_name)}</div>
        <div class="small muted">${esc(d.user.phone)} · ${esc(cityName(d.user.city_id))}</div>
        <div>${stars(d.user.rating_as_owner_avg, d.user.rating_as_owner_count)}</div>
      </div>
    </div>
    <button class="btn ghost" id="favBtn" style="margin-bottom:12px">المفضلة</button>
    <a class="btn" href="#/dashboard" style="display:block;text-align:center;margin-bottom:16px">لوحة القطعة وإدارة الإعلانات</a>
    <div class="section-title"><h2>قطعتي (${d.items.length})</h2><a class="link" href="#/add">+ أضيفي</a></div>
    <div class="list">${d.items.map(it => `<div class="booking"><img src="${esc(it.cover)}">
      <div class="info"><div style="font-weight:700">${esc(it.title)}</div>
      <div class="small muted">${typeName[it.item_type]} · ${money(it.price_per_day)} ج.م/يوم · ${it.views_count} مشاهدة</div>
      <div style="margin-top:6px"><span class="status ${it.status === 'active' ? 'accepted' : 'pending'}">${it.status === 'active' ? 'منشورة' : 'موقوفة'}</span></div>
      </div></div>`).join('') || '<div class="empty">لسه مفيش قطع</div>'}</div>
    <div class="section-title"><h2>تقييمات عليّا (${d.received.length})</h2></div>
    <div class="list">${d.received.map(r => `<div class="booking"><div style="flex:1"><div>${'★'.repeat(r.rating)} <b>${esc(r.author)}</b></div><div class="small muted">${esc(r.comment || '')}</div></div></div>`).join('') || '<div class="empty">مفيش تقييمات</div>'}</div>
    <div class="hr"></div>
    <div class="section-title"><h2>المساعدة والدعم</h2></div>
    <div class="help-section">
      <div class="help-card"><h3>الشكاوى والبلاغات</h3>
        <p>لو واجهتي مشكلة مع قطعة أو حجز، استخدمي زر البلاغ الموجود في صفحة القطعة، واكتبي تفاصيل المشكلة.</p>
        <a href="#/search">الانتقال للقطع</a></div>
      <div class="help-card"><h3>المساعدة</h3>
        <p>تقدري تراجعي تفاصيل الحجز من صفحة حجوزاتي، وتتواصلي مع صاحبة القطعة بخصوص الاستلام والإرجاع.</p>
        <a href="#/bookings">حجوزاتي</a></div>
      <div class="help-card" id="privacy"><h3>سياسة الخصوصية</h3>
        <p>نستخدم بيانات الحساب اللازمة لتشغيل التطبيق وإدارة الإعلانات والحجوزات. لا تنشري بياناتك الشخصية أو معلومات الدفع داخل الملاحظات العامة. لا نعرض بيانات الاتصال إلا وفق وظائف التطبيق المخصصة لذلك.</p>
        <p class="small muted">لا تمثل هذه النبذة سياسة خصوصية قانونية كاملة.</p></div>
      <div class="help-card" id="bookingRules"><h3>شروط الاستخدام</h3>
        <p>إرسال طلب الحجز لا يعني تأكيد الحجز؛ يجب انتظار موافقة صاحبة القطعة والاتفاق على التسليم والإرجاع والعربون.</p></div>
    </div>
    <div class="hr"></div>
    <button class="btn danger" id="logout">تسجيل خروج</button>`;
  $('#favBtn').onclick = () => { location.hash = '#/favorites'; };
  $('#logout').onclick = async () => { await api('/auth/logout', { body: {} }); S.me = null; location.hash = '#/home'; location.reload(); };
}

// ------------------------------------------------------------------ login

// ==========================================
// لوحة صاحبة القطعة
// ==========================================
async function renderDashboard() {
  if (!S.me) return renderLogin();
  view().innerHTML = `
    <div class="section-title"><h2>لوحة القطعة</h2><a href="#/profile" class="link">رجوع لحسابي</a></div>
    <div id="dashboardContent"><div class="empty">جاري تحميل بيانات قطعك...</div></div>`;
  try {
    const d = await api('/dashboard');
    const items = d.items || [];
    const requests = d.requests || {};
    const pendingCount = Number(requests.pending_count || 0);
    const oldest = requests.oldest;
    const content = $('#dashboardContent');
    if (!content) return;
    content.innerHTML = `
      <div class="help-card" style="margin-bottom:18px">
        <h3>طلبات جاية</h3>
        <div style="display:flex;align-items:center;justify-content:space-between;gap:12px;margin:14px 0">
          <div><div class="small muted">الطلبات المعلقة</div><div style="font-size:30px;font-weight:900">${pendingCount}</div></div>
          <div style="font-size:32px">📩</div>
        </div>
        ${oldest ? `<div class="small muted">أقدم طلب: ${esc(oldest.item_title || 'قطعة')} · ${formatArabicDate((oldest.created_at || '').slice(0, 10))}</div>`
                  : `<div class="small muted">مفيش طلبات معلقة حاليًا.</div>`}
        <a href="#/bookings" class="btn" style="display:block;text-align:center;margin-top:14px">عرض حجوزاتي والطلبات</a>
      </div>
      <div class="section-title"><h2>قطعك (${items.length})</h2><a href="#/add" class="link">+ إضافة قطعة</a></div>
      <div class="list">
        ${items.length ? items.map(it => `
          <div class="booking" style="display:block;margin-bottom:16px;padding:14px">
            <div style="display:flex;gap:12px;align-items:center">
              <img src="${esc(it.cover || '')}" alt="${esc(it.title)}" style="width:90px;height:110px;object-fit:cover;border-radius:12px">
              <div style="flex:1;min-width:0">
                <div style="font-weight:800;font-size:16px;margin-bottom:6px">${esc(it.title)}</div>
                <div class="small muted">${typeName[it.item_type] || ''}</div>
                <div style="display:flex;flex-wrap:wrap;gap:8px;margin-top:8px">
                  <span class="status accepted">👁 ${Number(it.views_count || 0)} مشاهدة</span>
                  <span class="status pending">📅 ${Number(it.bookings_count || 0)} حجز</span>
                </div>
                <div style="margin-top:8px"><span class="status ${it.status === 'active' ? 'accepted' : 'pending'}">${it.status === 'active' ? 'منشورة' : 'موقوفة'}</span></div>
              </div>
            </div>
            <div class="hr"></div>
            <form class="dashboard-edit" data-id="${esc(it.id)}">
              <div style="font-weight:800;margin-bottom:12px">تعديل بيانات الإيجار</div>
              <div style="display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:12px">
                <label><span class="small muted">السعر اليومي (جنيه)</span>
                  <input class="input" type="number" name="price_per_day" min="1" max="100000" step="0.01" required value="${Number(it.price_per_day || 0)}"></label>
                <label><span class="small muted">العربون (جنيه)</span>
                  <input class="input" type="number" name="deposit_amount" min="0" max="1000000" step="0.01" required value="${Number(it.deposit_amount || 0)}"></label>
                <label style="grid-column:1/-1"><span class="small muted">أقل مدة إيجار (بالأيام)</span>
                  <input class="input" type="number" name="min_rental_days" min="1" max="365" step="1" required value="${Number(it.min_rental_days || 1)}"></label>
              </div>
              <button type="submit" class="btn" style="margin-top:14px;width:100%">حفظ التعديلات</button>
            </form>
            <div style="display:grid;grid-template-columns:1fr 1fr;gap:10px;margin-top:12px">
              <a href="#/item/${encodeURIComponent(it.id)}" class="btn ghost" style="text-align:center">عرض القطعة والتقويم</a>
              <button type="button" class="btn ${it.status === 'active' ? 'danger' : ''} dashboard-toggle" data-id="${esc(it.id)}" data-status="${it.status === 'active' ? 'paused' : 'active'}">${it.status === 'active' ? 'إيقاف القطعة' : 'تشغيل القطعة'}</button>
            </div>
          </div>`).join('') : `<div class="empty">لسه مفيش قطع مضافة لحسابك. <a href="#/add" class="link">أضيفي أول قطعة</a></div>`}
      </div>`;

    content.querySelectorAll('.dashboard-edit').forEach(form => {
      form.addEventListener('submit', async e => {
        e.preventDefault();
        const id = form.dataset.id;
        const button = form.querySelector('button[type="submit"]');
        const data = new FormData(form);
        const body = { price_per_day: Number(data.get('price_per_day')), deposit_amount: Number(data.get('deposit_amount')), min_rental_days: Number(data.get('min_rental_days')) };
        if (!Number.isFinite(body.price_per_day) || body.price_per_day <= 0 || body.price_per_day > 100000) return toast('راجعي السعر اليومي');
        if (!Number.isFinite(body.deposit_amount) || body.deposit_amount < 0 || body.deposit_amount > 1000000) return toast('راجعي قيمة العربون');
        if (!Number.isInteger(body.min_rental_days) || body.min_rental_days < 1 || body.min_rental_days > 365) return toast('راجعي أقل مدة إيجار');
        button.disabled = true; button.textContent = 'جاري الحفظ...';
        try {
          await api(`/items/${encodeURIComponent(id)}`, { method: 'PATCH', body });
          toast('تم حفظ تعديلات القطعة ✓');
          await renderDashboard();
        } catch (err) {
          toast(err.message || 'حصل خطأ أثناء الحفظ');
          button.disabled = false; button.textContent = 'حفظ التعديلات';
        }
      });
    });

    content.querySelectorAll('.dashboard-toggle').forEach(button => {
      button.addEventListener('click', async () => {
        const id = button.dataset.id, status = button.dataset.status;
        if (!confirm(status === 'paused' ? 'توقفي نشر القطعة دي؟' : 'تشغّلي نشر القطعة دي؟')) return;
        button.disabled = true; button.textContent = 'جاري التحديث...';
        try {
          await api(`/items/${encodeURIComponent(id)}`, { method: 'PATCH', body: { status } });
          toast(status === 'paused' ? 'القطعة اتوقفت' : 'القطعة اتشغلت');
          await renderDashboard();
        } catch (err) {
          toast(err.message || 'مقدرناش نحدّث حالة القطعة');
          button.disabled = false; button.textContent = status === 'paused' ? 'إيقاف القطعة' : 'تشغيل القطعة';
        }
      });
    });
  } catch (e) {
    const content = $('#dashboardContent');
    if (content) content.innerHTML = `<div class="empty">${esc(e.message || 'مقدرناش نحمّل لوحة القطعة')}</div>`;
  }
}


function renderLogin(msg) {
  view().innerHTML = `
    <div class="section-title"><h2>تسجيل الدخول</h2></div>
    ${msg ? `<div class="note">${esc(msg)}</div>` : ''}
    <div class="field"><label>رقم الموبايل</label><input class="input" id="phone" inputmode="tel" placeholder="01xxxxxxxxx" value=""></div>
    <button class="btn" id="sendCode">ابعتيلي كود</button>
    <div id="step2" class="hidden">
      <div class="field" style="margin-top:14px"><label>الكود</label><input class="input" id="code" inputmode="numeric" placeholder="6 أرقام"></div>
      <div id="profileFields" class="hidden">
        <div class="field"><label>الاسم</label><input class="input" id="name" placeholder="اسمك"></div>
        <div class="field"><label>المدينة / الحي</label><select class="input" id="city">
          ${S.boot.governorates.map(g => `<optgroup label="${esc(g.name_ar)}">${S.boot.cities.filter(c => c.governorate_id === g.id).map(c => `<option value="${c.id}">${esc(c.name_ar)}</option>`).join('')}</optgroup>`).join('')}
        </select></div>
      </div>
      <button class="btn" id="verify">دخول</button>
      <p class="small muted center">في النسخة التجريبية الكود 123456</p>
    </div>`;
  let needsProfile = false;
  $('#sendCode').onclick = async () => {
    try {
      const r = await api('/auth/request-code', { body: { phone: $('#phone').value } });
      needsProfile = r.needs_profile;
      $('#step2').classList.remove('hidden');
      $('#profileFields').classList.toggle('hidden', !needsProfile);
      toast('الكود التجريبي: ' + r.dev_code);
    } catch (e) { toast(e.message); }
  };
  $('#verify').onclick = async () => {
    try {
      const r = await api('/auth/verify', { body: {
        phone: $('#phone').value, code: $('#code').value,
        full_name: needsProfile ? $('#name').value : undefined,
        city_id: needsProfile ? $('#city').value : undefined,
      } });
      S.me = r.user; toast('أهلاً ' + r.user.full_name.split(' ')[0]); location.hash = '#/home'; route();
    } catch (e) { toast(e.message); }
  };
}

// ------------------------------------------------------------------ notifications
async function openNotifications() {
  if (!S.me) return toast('سجلي دخول الأول');
  const d = await api('/notifications');
  const sheet = document.createElement('div');
  sheet.className = 'sheet';
  sheet.innerHTML = `<div class="sheet-inner">
    <div class="sheet-head"><h3>الإشعارات</h3><button class="icon-btn" id="x">✕</button></div>
    <div class="list">${d.notifications.map(n => `<div class="booking"><div style="flex:1">
      <div style="font-weight:700">${esc(n.title)}</div>
      <div class="small muted">${esc(n.body || '')}</div>
      <div class="small muted">${esc(String(n.created_at).slice(0, 16).replace('T', ' '))}</div>
    </div></div>`).join('') || '<div class="empty">مفيش إشعارات</div>'}</div></div>`;
  document.body.appendChild(sheet);
  $('#x', sheet).onclick = () => sheet.remove();
  api('/notifications/read', { body: {} }).catch(() => {});
}

// ------------------------------------------------------------------ favorites
async function toggleFav(id, btn) {
  if (!S.me) { toast('سجلي دخول الأول'); location.hash = '#/login'; return; }
  try {
    const r = await api('/favorites/' + id, { body: {} });
    S.favIds = S.favIds || [];
    if (r.favorite) S.favIds.push(id); else S.favIds = S.favIds.filter(x => x !== id);
    btn.classList.toggle('on', r.favorite);
    btn.textContent = r.favorite ? '♥' : '♡';
  } catch (e) { toast(e.message); }
}

async function renderFavorites() {
  if (!S.me) return renderLogin('سجلي دخول عشان تشوفي المفضلة');
  const d = await api('/favorites');
  view().innerHTML = `
    <div class="section-title"><h2>المفضلة (${d.items.length})</h2></div>
    ${d.items.length ? `<div class="grid">${d.items.map(card).join('')}</div>`
      : `<div class="empty">لسه مضفتيش حاجة للمفضلة<br><a class="link" href="#/search">تصفّحي القطع</a></div>`}`;
}

// ------------------------------------------------------------------ owner profile
async function renderOwner(id) {
  const d = await api('/users/' + id);
  const u = d.user;
  view().innerHTML = `
    <div class="owner" style="margin-top:0">
      <div class="avatar" style="width:56px;height:56px;font-size:22px">${esc(u.full_name[0] || '؟')}</div>
      <div style="flex:1">
        <div style="font-weight:800;font-size:17px">${esc(u.full_name)}</div>
        <div class="small muted">${esc(u.city)} · عضوة من ${esc(u.member_since)}</div>
        <div>${stars(u.rating, u.rating_count)}</div>
      </div>
    </div>
    <div class="spec-grid">
      <div class="spec"><div class="k">عدد القطع</div><div class="v">${d.stats.item_count}</div></div>
      <div class="spec"><div class="k">معدل الرد</div><div class="v">${d.stats.response_rate === null ? '—' : d.stats.response_rate + '%'}</div></div>
    </div>
    ${u.bio ? `<div class="note">${esc(u.bio)}</div>` : ''}
    <div class="section-title"><h2>قطعها (${d.items.length})</h2></div>
    ${d.items.length ? `<div class="grid">${d.items.map(card).join('')}</div>` : '<div class="empty">مفيش قطع منشورة</div>'}
    <div class="section-title"><h2>تقييمات عليها (${d.reviews.length})</h2></div>
    <div class="list">${d.reviews.map(r => `<div class="booking"><div style="flex:1">
      <div>${'★'.repeat(r.rating)} <b>${esc(r.author)}</b></div>
      <div class="small muted">${esc(r.comment || '')}</div></div></div>`).join('') || '<div class="empty">لسه مفيش تقييمات</div>'}</div>`;
}

// ------------------------------------------------------------------ router
async function route() {
  const hash = location.hash.replace(/^#\/?/, '') || 'home';
  const [page, param] = hash.split('/');
  S.route = page;
  setNav(page);
  window.scrollTo(0, 0);
  try {
    if (page === 'item') return renderItem(param);
    if (page === 'owner') return renderOwner(param);
    if (page === 'favorites') return renderFavorites();
    if (page === 'search') { renderSearch(); if (!S.items.length) { await refreshGrid(); renderSearch(); } return; }
    if (page === 'add') return renderAdd();
    if (page === 'bookings') return renderBookings();
    if (page === 'profile') return renderProfile();
    if (page === 'dashboard') return renderDashboard();
    if (page === 'login') return renderLogin();
    return renderHome();
  } catch (e) {
    view().innerHTML = `<div class="empty">${esc(e.message)}</div>`;
  }
}

async function init() {
  S.boot = await api('/bootstrap');
  S.me = S.boot.me;
  document.querySelectorAll('#nav button').forEach(b => b.onclick = () => { location.hash = '#/' + b.dataset.route; });
  $('#profileBtn').onclick = () => { location.hash = S.me ? '#/profile' : '#/login'; };
  $('#notifBtn').onclick = openNotifications;
  if (S.boot.unread) {
    const badge = document.createElement('span');
    badge.className = 'bell-badge'; badge.textContent = S.boot.unread;
    $('#notifBtn').appendChild(badge);
  }
  $('#logo').onclick = () => { location.hash = '#/home'; };
  document.addEventListener('click', (e) => {
    const b = e.target.closest('.fav-btn');
    if (!b) return;
    e.preventDefault(); e.stopPropagation();
    toggleFav(b.dataset.id, b);
  });
  if (S.me) { try { S.favIds = (await api('/favorites/ids')).ids; } catch (e) { S.favIds = []; } }
  window.addEventListener('hashchange', route);
  route();
  if (location.search.includes('filters')) setTimeout(openFilters, 600);
}
init();
