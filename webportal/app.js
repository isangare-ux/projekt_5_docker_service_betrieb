const portalConfig = {
  version: "v1.0",
  supportEmail: "support@nordstern.local",
  maintenanceText:
    "Am Freitag findet zwischen 14:00 und 15:00 Uhr eine kurze Wartung am internen Webportal statt."
};

function setText(id, text) {
  const element = document.getElementById(id);

  if (element) {
    element.textContent = text;
  }
}

function setSupportEmail(email) {
  const element = document.getElementById("supportEmail");

  if (element) {
    element.textContent = email;
    element.href = `mailto:${email}`;
  }
}

function setToday() {
  const today = new Date();

  const formattedDate = today.toLocaleDateString("de-DE", {
    day: "2-digit",
    month: "2-digit",
    year: "numeric"
  });

  setText("today", formattedDate);
}

function initializePortal() {
  setText("version", portalConfig.version);
  setText("maintenanceText", portalConfig.maintenanceText);
  setSupportEmail(portalConfig.supportEmail);
  setToday();
}

initializePortal();
