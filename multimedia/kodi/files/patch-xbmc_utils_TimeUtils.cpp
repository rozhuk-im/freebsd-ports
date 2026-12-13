--- xbmc/utils/TimeUtils.cpp.orig	2026-10-27 20:22:37 UTC
+++ xbmc/utils/TimeUtils.cpp
@@ -37,7 +37,7 @@ int64_t CurrentHostCounter(void)
   return( (int64_t)PerformanceCount.QuadPart );
 #else
   struct timespec now = {};
-#if defined(TARGET_ANDROID) || defined(TARGET_WASM)
+#if defined(TARGET_ANDROID) || defined(TARGET_WASM) || defined(TARGET_FREEBSD)
   clock_gettime(CLOCK_MONOTONIC, &now);
 #else
   clock_gettime(CLOCK_MONOTONIC_RAW, &now);
