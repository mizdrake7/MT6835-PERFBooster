#!/system/bin/sh
# Early boot props

setprop debug.smart_scheduling 1
setprop debug.multicore.processing 1
setprop debug.disable_sched_boost false
setprop debug.threadedOpt 1

settings put global persist.zygote.preload_threads 3
settings put global sys.usap.enable true
settings put global zygote.critical_window.minute 6
