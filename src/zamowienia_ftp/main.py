"""Ingestion zamówień z FTP do data lake'a — Cloud Run Job (ścieżka A).

6.8: szkielet. Uruchamiamy lokalnie i sprawdzamy, że środowisko działa.
6.9: tu powstanie prawdziwa logika.
"""
import config


def main():
    print(f"hello world — źródło: {config.ZRODLO}, bucket: {config.BUCKET}")


if __name__ == "__main__":
    main()
