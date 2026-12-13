--- cmake/modules/FindLibDvdRead.cmake.orig	2026-10-21 16:07:36 UTC
+++ cmake/modules/FindLibDvdRead.cmake
@@ -72,6 +72,9 @@ if(NOT TARGET LIBRARY::${CMAKE_FIND_PACKAGE_NAME})
     # If we do not do this, it may find system libs outside of DEPENDS_PATH, or not find anything at all
     set(CONFIGURE_COMMAND ${${${CMAKE_FIND_PACKAGE_NAME}_MODULE}_dev_env}
                           ${configure_env_mod}
+                          ${CMAKE_COMMAND} -E env
+                          PKG_CONFIG=${PKG_CONFIG_EXECUTABLE}
+                          PKG_CONFIG_PATH=${DEPENDS_PATH}/libdata/pkgconfig
                           ${MESON_EXECUTABLE} setup ./build
                           --cmake-prefix-path=['${DEPENDS_PATH}/lib/cmake']
                           --prefix=${DEPENDS_PATH}
