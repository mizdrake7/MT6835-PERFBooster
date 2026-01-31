#!/system/bin/sh
sleep 25

# ================= WIFI / NETWORK =================
cmd wifi force-country-code enabled US

settings put system cloud_weak_network_switch_enabled off
settings put system cloud_enable_wifi_nss_switch false
settings put system cloud_network_priority_enabled off
settings put system cloud_mtk_wifi_traffic_priority_mode off

settings put global wifi_scan_throttling_enabled 0
settings put global network_avoid_bad_wifi 0 0

settings put system cloud_min_rssi_for_data_switch_24GHzwifi -100
settings put system cloud_min_rssi_for_data_switch_5GHzwifi -100

# ================= CPU / UCLAMP =================
settings put global uclamp_min_top_app 25
settings put global uclamp_min_high_scheduling_group 20
settings put global uclamp_min_latency_sensitive 30

# ================= GPU / RENDER =================
setprop debug.hwui.renderer skiavk
setprop debug.hwui.default_renderer skiavk
setprop debug.renderengine.backend skiavk
setprop debug.renderengine.vulkan true

setprop debug.hwui.render_thread true
setprop debug.hwui.render_thread_count 2
setprop debug.skia.num_render_threads 2

setprop debug.hwui.use_partial_updates true
setprop debug.hwui.enable_partial_updates true
setprop debug.hwui.skip_empty_damage true
setprop debug.hwui.use_buffer_age true

# ================= VSYNC / LATENCY =================
setprop debug.sf.vsync_reactor 1
setprop debug.sf.enable_vsync_immed 1
setprop debug.sf.enable_vsync_phase_offsets true
setprop debug.choreographer.low_latency 1
setprop debug.choreographer.zero_jitter 1

# ================= DISPLAY =================
settings put system peak_refresh_rate 90.0
settings put system min_refresh_rate 60.0
settings put secure refresh_rate_mode 1
settings put global persist.sys.smartfps 0
settings put global persist.sys.dynamic_fps.enable 0

# ================= MEMORY =================
settings put global app_standby_enabled 1
settings put global cached_apps_freezer 1

device_config put activity_manager use_compaction true
device_config put activity_manager bg_prompt_fgs_on_long_running 1
device_config put app_hibernation app_hibernation_enabled 1

# ================= INPUT =================
settings put secure tap_duration_threshold 0.0
settings put secure touch_blocking_period 0.0

# ================= IO =================
settings put global iorapd.readahead.enable true
settings put global persist.preload.common 1
settings put global iop.enable_prefetch_ofr 1

# ================= AUDIO =================
settings put global vendor.audio.low.latency true
settings put global audio.offload.enable true
settings put global audio.offload.pcm.enable true
settings put global audio.deep_buffer.media true
settings put global audio_safe_volume_state 0
settings put global audio.safemedia.bypass true
settings put global af.resampler.quality 255
settings put global persist.af.resampler.quality 255

# ================= POWER =================
settings put global dynamic_power_savings_enabled 0
settings put global background_power_saving_enable 0
settings put global app_restriction_enabled false
settings put global enhanced_processing 1
settings put system intelligent_sleep_mode 0
settings put secure adaptive_sleep 0
settings put global automatic_power_save_mode 0
settings put global battery_saver_constants ""

# ================= FINAL =================
cmd activity idle-maintenance
cmd package compile -m speed-profile -a
