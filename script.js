// Gallery functionality
const thumbnails = document.querySelectorAll('.thumbnail');
const largeImage = document.getElementById('largeImage');

thumbnails.forEach(thumbnail => {
    thumbnail.addEventListener('click', () => {
        largeImage.src = thumbnail.src;
        largeImage.style.display = 'block';
    });
});