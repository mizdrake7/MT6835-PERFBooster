# MT6835-PERFBooster

🔥 **Aggressive performance Magisk module for MediaTek MT6835 devices**

This module applies a large set of **CPU, GPU, Wi-Fi, UI, scheduler, audio, and power optimizations** automatically on every boot using Magisk.

Designed for **performance-first users**, gamers, and power users on **MIUI / HyperOS / AOSP-based ROMs**.

---

## ✨ Features

### 📶 Wi-Fi & Network
- Forces **US Wi-Fi regulatory domain**
- Disables MIUI cloud Wi-Fi interference
- Disables weak network auto-switching
- Disables bad Wi-Fi avoidance
- Removes Wi-Fi scan throttling
- Allows Wi-Fi usage even at very low RSSI
- Keeps mobile data active for fast handover

**Result:** More stable Wi-Fi, fewer drops, better throughput

---

### 🧠 CPU & Scheduler
- Enables smart scheduling and multicore processing
- Raises UCLAMP minimums for:
  - Foreground apps
  - High-priority tasks
  - Latency-sensitive processes
- Optimizes Zygote preload & USAP

**Result:** Faster app launches, smoother multitasking

---

### 🎮 GPU, UI & Rendering
- Forces **Skia Vulkan (skiavk)**
- Enables Vulkan RenderEngine backend
- Multi-threaded rendering
- Partial UI updates and buffer age optimization
- Low-latency Choreographer and VSync tuning

**Result:** Smoother animations, better frame pacing, improved gaming UI

---

### 🖥 Display & Touch
- Locks refresh rate behavior
- Disables dynamic / smart FPS switching
- Removes touch latency thresholds

**Result:** Faster touch response and consistent FPS

---

### 🧹 Memory & App Management
- Enables memory compaction
- Enables cached app freezer
- Enables app hibernation

**Result:** Less app reloads, better RAM usage

---

### 📂 I/O & Prefetch
- Enables read-ahead and preload optimizations

**Result:** Faster app and game loading times

---

### 🔊 Audio
- Enables low-latency audio paths
- Enables PCM & deep buffer offload
- Sets maximum resampler quality
- Bypasses safe volume restrictions

**Result:** Lower audio latency and cleaner output

---

### 🔋 Power Behavior
- Disables aggressive power saving
- Disables adaptive sleep
- Prevents background throttling

**Result:** Sustained performance (⚠️ higher battery drain)

---

### 🛠 System Maintenance
- Triggers Android idle maintenance
- Compiles apps using `speed-profile`

---

## 📦 Installation

1. Install **Magisk**
2. Download `MT6835-PERFBooster.zip`
3. Open Magisk → **Modules**
4. Tap **Install from storage**
5. Select the ZIP
6. Reboot

---

## ⚠️ Warnings

- This module is **aggressive**
- Expect:
  - Higher battery drain
  - Increased heat under load
- Recommended for:
  - Gaming
  - Heavy multitasking
  - Performance-focused daily use

If boot issues occur:
- Boot to recovery
- Disable the module via Magisk

---

## 📱 Compatibility

- MediaTek **MT6835**
- MIUI / HyperOS
- AOSP-based ROMs
- Magisk 25+

Some settings may silently fail on certain ROMs — this is normal and safe.

---

## 📜 Changelog

### v1.1
- Full command verification
- Fixed `network_avoid_bad_wifi 0 0`
- Improved boot timing
- Cleaned duplicates

---

## 🧑‍💻 Author
**Christopher**

---

## 📝 Disclaimer
Use at your own risk.  
This module prioritizes performance over battery life and thermals.
