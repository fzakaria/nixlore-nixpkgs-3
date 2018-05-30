From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.3.0 -> 1.3.1
Date: Wed, 30 May 2018 18:18:46 +0000
Message-ID: <41263.c393265432@nixpkgs.nixlore.dev>
In-Reply-To: <41263@nixpkgs.nixlore.dev>
References: <41263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41263#issuecomment-393265432
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41263&attempt_id=e3ac10dd-8db7-4381-8a36-c6ff2299aef9)

Attempted: qutebrowser

Partial log (click to expand)
```
[3358/17529] CXX obj/third_party/WebKit/Source/platform/wtf/wtf/strtod.o
[3359/17529] CXX obj/services/service_manager/public/interfaces/interfaces/connector.mojom.o
[3360/17529] ACTION //third_party/WebKit/Source/bindings/core/v8:generate_bindings_core_v8_interfaces(/build/qtwebengine-everywhere-src-5.10.1/src/toolchain:target)
[3361/17529] CXX obj/third_party/WebKit/Source/platform/wtf/wtf/double-conversion.o
building of '/nix/store/b06vzsl0n5ihfvjzgiric3wwgffh5r9z-qtwebengine-5.10.1.drv' timed out after 3600 seconds
export "SOURCE_ROOT=/build/qtwebkit-opensource-src-5.9.1/Source/WebCore" && perl -I/build/qtwebkit-opensource-src-5.9.1/Source/WebCore/bindings/scripts /build/qtwebkit-opensource-src-5.9.1/Source/WebCore/bindings/scripts/generate-bindings.pl --defines "LANGUAGE_JAVASCRIPT=1 ENABLE_3D_RENDERING=1 ENABLE_ACCELERATED_2D_CANVAS=1 ENABLE_BLOB=1 ENABLE_CANVAS_PATH=1 ENABLE_CHANNEL_MESSAGING=1 ENABLE_CSS_BOX_DECORATION_BREAK=1 ENABLE_CSS_COMPOSITING=1 ENABLE_CSS_EXCLUSIONS=1 ENABLE_CSS_FILTERS=1 ENABLE_CSS_IMAGE_SET=1 ENABLE_CSS_REGIONS=1 ENABLE_CSS_SHAPES=1 ENABLE_CSS_STICKY_POSITION=1 ENABLE_CSS_TRANSFORMS_ANIMATIONS_UNPREFIXED=1 ENABLE_DATALIST_ELEMENT=1 ENABLE_DETAILS_ELEMENT=1 ENABLE_DEVICE_ORIENTATION=1 ENABLE_DOWNLOAD_ATTRIBUTE=1 ENABLE_FAST_MOBILE_SCROLLING=1 ENABLE_FILTERS=1 ENABLE_FTPDIR=1 ENABLE_FULLSCREEN_API=1 ENABLE_GEOLOCATION=1 ENABLE_GESTURE_EVENTS=1 ENABLE_ICONDATABASE=1 ENABLE_IFRAME_SEAMLESS=1 ENABLE_INDEXED_DATABASE=1 ENABLE_INPUT_TYPE_COLOR=1 ENABLE_INSPECTOR=1 ENABLE_INSPECTOR_SERVER=1 ENABLE_JAVASCRIPT_DEBUGGER=1 ENABLE_LEGACY_NOTIFICATIONS=1 ENABLE_LEGACY_VIEWPORT_ADAPTION=1 ENABLE_LEGACY_VENDOR_PREFIXES=1 ENABLE_LEGACY_WEB_AUDIO=1 ENABLE_LINK_PREFETCH=1 ENABLE_METER_ELEMENT=1 ENABLE_MHTML=1 ENABLE_NOTIFICATIONS=1 ENABLE_ORIENTATION_EVENTS=1 ENABLE_PAGE_VISIBILITY_API=1 ENABLE_PROGRESS_ELEMENT=1 ENABLE_RESOLUTION_MEDIA_QUERY=1 ENABLE_REQUEST_ANIMATION_FRAME=1 ENABLE_SHARED_WORKERS=1 ENABLE_SMOOTH_SCROLLING=1 ENABLE_SQL_DATABASE=1 ENABLE_SUBPIXEL_LAYOUT=1 ENABLE_SVG=1 ENABLE_SVG_FONTS=1 ENABLE_TOUCH_ADJUSTMENT=1 ENABLE_TOUCH_EVENTS=1 ENABLE_TOUCH_SLIDER=1 ENABLE_VIDEO_TRACK=1 ENABLE_VIEW_MODE_CSS_MEDIA=1 ENABLE_WEB_SOCKETS=1 ENABLE_WEB_TIMING=1 ENABLE_WORKERS=1 ENABLE_XHR_TIMEOUT=1 ENABLE_XSLT=1 ENABLE_NETSCAPE_PLUGIN_API=1 ENABLE_PLUGIN_PROCESS=1 ENABLE_WEBGL=1 ENABLE_VIDEO=1 ENABLE_GAMEPAD=1" --generator JS --include Modules/filesystem --include Modules/geolocation --include Modules/indexeddb --include Modules/mediasource --include Modules/notifications --include Modules/quota --include Modules/webaudio --include Modules/webdatabase --include Modules/websockets --include css --include dom --include editing --include fileapi --include html --include html/canvas --include html/shadow --include html/track --include inspector --include loader/appcache --include page --include plugins --include storage --include svg --include testing --include workers --include xml --outputDir generated --supplementalDependencyFile generated/supplemental_dependency.tmp --idlAttributesFile /build/qtwebkit-opensource-src-5.9.1/Source/WebCore/bindings/scripts/IDLAttributes.txt --preprocessor "/nix/store/llhbz192yikrcn00x3zhrg4adqrrg5nc-qtbase-5.10.1-dev/bin/moc -E" html/HTMLTableCellElement.idl
building of '/nix/store/swjl04z000idc50z65qgq32lak51insi-qtwebkit-5.9.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/hf8c114rscns06z7g0wmrvlvm66pn8yp-python3.6-PyQt-5.10.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/kf7akrni8lf6q0s1jhdnrd93y9kqbb49-qutebrowser-1.3.1.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/kf7akrni8lf6q0s1jhdnrd93y9kqbb49-qutebrowser-1.3.1.drv' failed
```
