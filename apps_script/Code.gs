function doGet(e) {
  var token = PropertiesService.getScriptProperties().getProperty('SECRET_TOKEN');
  if (!token || (e && e.parameter && e.parameter.token) !== token) {
    return _json({ error: 'denied' });
  }
  var sheet = SpreadsheetApp.getActiveSpreadsheet().getSheets()[0];
  return _json(sheet.getDataRange().getValues());
}

function _json(obj) {
  return ContentService
    .createTextOutput(JSON.stringify(obj))
    .setMimeType(ContentService.MimeType.JSON);
}
