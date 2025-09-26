const PDFDocument = require('pdfkit');
const path = require('path');
const fs = require('fs');

const makeWillModel = require('../models/makeWill');

exports.getMakeWill = async (req, res) => {
   return res.json('success');
}

const createEstatePdf = (data) => {
   
}

exports.updateWills = async (req, res) => {
   var result = await makeWillModel.UpdateWills(req);


   res.json(result)
}

exports.getEstateWill = async(req, res) => {
   var result = await makeWillModel.GetEstateWill(req);

   res.json(result)
}

exports.updateEstateWill = async(req, res) => {
   var result = await makeWillModel.UpdateEstateWill(req);

   res.json(result)
}

exports.deleteEstateWill = async(req, res) => {
   var result = await makeWillModel.deleteEstateWill(req);

   res.json(result)
}

exports.createEstateWill = async(req, res) => {
   var result = await makeWillModel.InsertEstateWill(req);

   res.json(result)
}

exports.createWills = async (req, res) => {

   const relativePath = path.join('', Date.now().toString() + '.pdf');
    const filePath = path.join(__dirname, '../../public', '/data' + relativePath);

    // Set padding/margin
    const padding = 28; // 1cm in points

    // Create a new PDF document with padding
    const doc = new PDFDocument({
        pdfVersion: '1.5',
        lang: 'ja-JP',
        tagged: true,
        displayTitle: true,
        margin: padding
    });

    // Stream the document to a file
    const writeStream = fs.createWriteStream(filePath);
    doc.pipe(writeStream);

    // Draw the border
    doc.rect(padding / 2, padding / 2, doc.page.width - padding, doc.page.height - padding)
        .stroke();

    // Add text to the document
    doc.font('./public/assets/fonts/static/NotoSansJP-Bold.ttf');

    doc.fontSize(20).text(`財産目録見本: ${req.body.will_real_estate}`, {
        align: 'left',
        width: doc.page.width - padding * 2
    });
    doc.moveDown();
    doc.fontSize(18).text(`遺言書作成日': ${req.body.will_real_estate}`, {
        align: 'left',
        width: doc.page.width - padding * 2
    });
    doc.moveDown();
    doc.moveDown();
    doc.fontSize(16).text(`簡単な説明:`, {
        align: 'left',
        width: doc.page.width - padding * 2
    });
    doc.moveDown();
    doc.fontSize(15).text(req.body.will_note, {
        align: 'left',
        width: doc.page.width - padding * 2
    });

    // Finalize the document
    doc.end();

    req.body.will_real_url = relativePath;

    var result = await makeWillModel.UpdateWills(req);

    writeStream.on('finish', () => {
        return res.json(result);
    });

    return res.json({
      relativePath
    });
}