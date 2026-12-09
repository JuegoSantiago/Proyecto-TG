import requests
import time

API_URL = "https://proyecto-production-bb60.up.railway.app/api/v1/telemetry"
DEVICE_ID = 1

valores_normales = [
    {"voltaje": 119.2, "corriente": 4.8, "frecuencia": 60.0},
    {"voltaje": 118.7, "corriente": 5.1, "frecuencia": 59.9},
    {"voltaje": 120.1, "corriente": 4.5, "frecuencia": 60.1},
    {"voltaje": 118.9, "corriente": 5.3, "frecuencia": 60.0},
    {"voltaje": 119.5, "corriente": 4.9, "frecuencia": 59.8},
    {"voltaje": 120.3, "corriente": 4.6, "frecuencia": 60.0},
    {"voltaje": 118.4, "corriente": 5.0, "frecuencia": 60.1},
    {"voltaje": 119.8, "corriente": 4.7, "frecuencia": 59.9},
    {"voltaje": 120.0, "corriente": 5.2, "frecuencia": 60.0},
    {"voltaje": 119.1, "corriente": 4.8, "frecuencia": 60.0},
]

print(f"Enviando {len(valores_normales)} lecturas a {API_URL}")
print("=" * 60)

for i, vals in enumerate(valores_normales, 1):
    payload = {
        "dispositivo_id": DEVICE_ID,
        "voltaje": vals["voltaje"],
        "corriente": vals["corriente"],
        "frecuencia": vals["frecuencia"],
    }

    try:
        resp = requests.post(API_URL, json=payload, timeout=10)
        data = resp.json()
        status = "OK" if resp.status_code == 201 else f"ERROR {resp.status_code}"
        ia = data.get("ia_resultado", {})
        anomalia = ia.get("anomalia", "N/A")
        score = ia.get("score", "N/A")
        print(f"[{i}/10] {status} | V={vals['voltaje']}V  I={vals['corriente']}A  F={vals['frecuencia']}Hz | Anomalia={anomalia}  Score={score}")
    except Exception as e:
        print(f"[{i}/10] ERROR: {e}")

    if i < 10:
        time.sleep(3)

print("=" * 60)
print("Simulacro completado.")
