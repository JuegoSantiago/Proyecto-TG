#ifndef CONFIG_H
#define CONFIG_H

// ─── WiFi ─────────────────────────────────────────────────
const char* WIFI_SSID      = "TU_WIFI_SSID";
const char* WIFI_PASSWORD  = "TU_WIFI_PASSWORD";

// ─── API ───────────────────────────────────────────────────
const char* API_BASE_URL   = "https://proyectosantiagotg-production.up.railway.app";
const int   DEVICE_ID      = 1;

// ─── Pines ADC ─────────────────────────────────────────────
const int   PIN_ZMPT101B   = 3;   // Voltaje (ZMPT101B)
const int   PIN_SCT013     = 6;   // Corriente (SCT-013)

// ─── Parámetros de muestreo ────────────────────────────────
const int   SAMPLES        = 1500;   
const int   SAMPLE_DELAY   = 600;    
const float VREF           = 3.3;    // Voltaje de referencia del ADC

// ─── Calibración (ajustar con multímetro) ──────────────────
const float VOLTAGE_CAL    = 900.0;  // factor ZMPT101B
const float CURRENT_CAL    = 780.0;   // Relación SCT-013-100: 100A / 1V

// ─── Intervalo de envío (ms) ───────────────────────────────
const int   SEND_INTERVAL  = 6000;

#endif
