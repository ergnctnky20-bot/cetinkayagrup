// Tema değiştirme butonunu ve gövdeyi seçiyoruz
const themeToggle = document.getElementById('theme-toggle');
const body = document.body;

// Butona tıklandığında yapılacak işlem
themeToggle.addEventListener('click', () => {
    // Eğer 'data-theme' özelliği 'dark' ise kaldır (beyaz yap)
    if (body.getAttribute('data-theme') === 'dark') {
        body.removeAttribute('data-theme');
        themeToggle.textContent = 'Koyu Tema';
    } 
    // Yoksa 'dark' özelliğini ekle (siyah yap)
    else {
        body.setAttribute('data-theme', 'dark');
        themeToggle.textContent = 'Açık Tema';
    }
});