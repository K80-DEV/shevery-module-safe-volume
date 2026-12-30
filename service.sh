#!/system/bin/sh
# Safe Volume Override v1.1 — boot-time apply.
# v1.0 core (cumulative CSD + safe-volume suppression) PLUS dose reset,
# CSD-as-a-feature off-switch, and a prop-level bypass attempt.
# KNOWN LIMITATION: the momentary-exposure warning (CSD_WARNING_MOMENTARY_EXPOSURE,
# fires at the 100.0 dBA RS2 ceiling, 20h cooldown) is computed inside audioserver/HAL
# from rendered PCM. No ADB-shell setting can fully suppress it on locked stock builds.
# Real fixes: RJDSP A-weighting EQ (Option 1) or root (Option 5).
sleep 10
# --- v1.0 core (proven working — do not remove) ---
settings put global audio_safe_csd_next_warning 999999.0
settings put global safe_media_volume_enabled 0
settings put global audio_safe_volume_state 3
# --- v1.1 additions ---
settings put global audio_safe_csd_current_value 0.0
settings put global audio_safe_csd_dose_records null
settings put secure audio_safe_csd_as_a_feature_enabled 0
setprop audio.safemedia.bypass true 2>/dev/null || true
setprop audio.safemedia.csd.force false 2>/dev/null || true
exit 0
