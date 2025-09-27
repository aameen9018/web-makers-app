const Jimp = require('jimp')
const path = require('path')

const src = path.join(__dirname, 'webmakers_logo.png')
const dest = path.join(__dirname, 'icon.png')

Jimp.read(src)
  .then(image => {
    // Resize to 256x256, keeping aspect by cover
    image.cover(256, 256, Jimp.HORIZONTAL_ALIGN_CENTER | Jimp.VERTICAL_ALIGN_MIDDLE)
    return image.writeAsync(dest)
  })
  .then(() => console.log('Wrote', dest))
  .catch(err => {
    console.error('Failed to resize icon:', err)
    process.exit(1)
  })
