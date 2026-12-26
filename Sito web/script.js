const languageButtons=document.querySelectorAll('[data-lang]');
function setLanguage(lang){document.documentElement.lang=lang;document.querySelectorAll('[data-it][data-en]').forEach(el=>{el.innerHTML=el.dataset[lang]});languageButtons.forEach(btn=>btn.classList.toggle('selected',btn.dataset.lang===lang));localStorage.setItem('monika-language',lang)}
const savedLanguage=localStorage.getItem('monika-language');if(savedLanguage==='en')setLanguage('en');
languageButtons.forEach(btn=>btn.addEventListener('click',()=>setLanguage(btn.dataset.lang)));
const menu=document.querySelector('.main-nav'),menuButton=document.querySelector('.menu-toggle');menuButton?.addEventListener('click',()=>{const open=menu.classList.toggle('open');menuButton.setAttribute('aria-expanded',String(open))});
const lightbox=document.querySelector('.lightbox');document.querySelectorAll('.art-card').forEach(card=>card.addEventListener('click',()=>{const image=lightbox.querySelector('img');image.src=card.dataset.full;image.alt=card.querySelector('img').alt;lightbox.classList.add('open');lightbox.setAttribute('aria-hidden','false');document.body.style.overflow='hidden'}));
function closeLightbox(){lightbox?.classList.remove('open');lightbox?.setAttribute('aria-hidden','true');document.body.style.overflow=''}
lightbox?.addEventListener('click',e=>{if(e.target===lightbox||e.target.closest('.lightbox-close'))closeLightbox()});document.addEventListener('keydown',e=>{if(e.key==='Escape')closeLightbox()});
document.querySelectorAll('#year').forEach(el=>el.textContent=new Date().getFullYear());
