const fs = require('fs')
const path = require('path')
const pngToIco = require('png-to-ico')

const inputPng = path.join(__dirname, 'webmakers_logo.png')
const outIco = path.join(__dirname, 'icon.ico')

if (!fs.existsSync(inputPng)) {
  console.error('Input PNG not found:', inputPng)
  process.exit(1)
}

pngToIco(inputPng)
  .then(buf => fs.writeFileSync(outIco, buf))
  .then(() => console.log('Wrote', outIco))
  .catch(err => {
    console.error('Failed to create icon:', err)
    process.exit(2)
  })
