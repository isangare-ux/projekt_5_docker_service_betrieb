#!/usr/bin/env python3
from datetime import datetime
from pathlib import Path


PROJECT_DIR = Path(__file__).resolve().parent.parent
REPORTS_DIR = PROJECT_DIR / "reports"
LOGS_DIR = PROJECT_DIR / "logs"


def main() -> None:
    REPORTS_DIR.mkdir(exist_ok=True)
    report_file = REPORTS_DIR / f"report_{datetime.now():%Y%m%d_%H%M%S}.txt"
    log_files = sorted(LOGS_DIR.glob("*.log"))

    lines = [
        "Projektbericht: Docker Service Betrieb",
        f"Erstellt am: {datetime.now():%Y-%m-%d %H:%M:%S}",
        "",
        "Gefundene Logdateien:",
    ]
    lines.extend(f"- {path.name}" for path in log_files)

    if not log_files:
        lines.append("- Keine Logdateien vorhanden")

    report_file.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"Report erstellt: {report_file}")


if __name__ == "__main__":
    main()
