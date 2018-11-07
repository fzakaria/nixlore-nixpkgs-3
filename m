From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-esr-60: 60.2.2 -> 60.3.0 [critical security fixes]
Date: Wed, 07 Nov 2018 11:01:56 +0000
Message-ID: <49690.c436587197@nixpkgs.nixlore.dev>
In-Reply-To: <49690@nixpkgs.nixlore.dev>
References: <49690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49690#issuecomment-436587197
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49690&attempt_id=c5f84b90-9fd8-44b6-910e-357a1bd90f16)

Attempted: firefox-esr-60

Partial log (click to expand)
```
rm -f libdom_clients_api.a
/build/firefox-60.3.0/obj-x86_64-pc-linux-gnu/_virtualenv/bin/python /build/firefox-60.3.0/config/expandlibs_gen.py -o libdom_clients_api.a.desc Unified_cpp_dom_clients_api0.o
make[3]: Leaving directory '/build/firefox-60.3.0/obj-x86_64-pc-linux-gnu/dom/clients/api'
make[3]: Entering directory '/build/firefox-60.3.0/obj-x86_64-pc-linux-gnu/dom/commandhandler'
mkdir -p '.deps/'
/nix/store/10yq7kwlvbc6h658izmrlsspry1g9f3c-gcc-wrapper-7.3.0/bin/g++ -o Unified_cpp_dom_commandhandler0.o -c -I/build/firefox-60.3.0/obj-x86_64-pc-linux-gnu/dist/stl_wrappers -I/build/firefox-60.3.0/obj-x86_64-pc-linux-gnu/dist/system_wrappers -include /build/firefox-60.3.0/config/gcc_hidden.h -DNDEBUG=1 -DTRIMMED=1 -DSTATIC_EXPORTABLE_JS_API -DMOZ_HAS_MOZGLUE -DMOZILLA_INTERNAL_API -DIMPL_LIBXUL -I/build/firefox-60.3.0/dom/commandhandler -I/build/firefox-60.3.0/obj-x86_64-pc-linux-gnu/dom/commandhandler -I/build/firefox-60.3.0/obj-x86_64-pc-linux-gnu/dist/include -I/nix/store/bwgz69gc4rg6qslb30hbbw33ipmf1zcn-nspr-4.20-dev/include -I/nix/store/iyiivh80rga215nzmwsmakz1riam5ddk-nss-3.39-dev/include/nss -I/nix/store/lmv7cpljbqzbn0mxfpnk2knsm4c6bq12-pixman-0.34.0/include/pixman-1 -fPIC -DMOZILLA_CLIENT -include /build/firefox-60.3.0/obj-x86_64-pc-linux-gnu/mozilla-config.h -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -Wall -Wempty-body -Wignored-qualifiers -Woverloaded-virtual -Wpointer-arith -Wsign-compare -Wtype-limits -Wunreachable-code -Wwrite-strings -Wno-invalid-offsetof -Wc++1z-compat -Wduplicated-cond -Wimplicit-fallthrough -Wno-error=maybe-uninitialized -Wno-error=deprecated-declarations -Wno-error=array-bounds -Wno-error=free-nonheap-object -Wformat -Wformat-security -Wformat-overflow=2 -fno-sized-deallocation -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fno-exceptions -fno-strict-aliasing -fno-rtti -ffunction-sections -fdata-sections -fno-exceptions -fno-math-errno -pthread -pipe -I/nix/store/27pkx59vp8l32k8xq30fz4vbq3hspc59-icu4c-59.1-dev/include -g -freorder-blocks -O2 -fomit-frame-pointer  -MD -MP -MF .deps/Unified_cpp_dom_commandhandler0.o.pp   /build/firefox-60.3.0/obj-x86_64-pc-linux-gnu/dom/commandhandler/Unified_cpp_dom_commandhandler0.cpp
/nix/store/10yq7kwlvbc6h658izmrlsspry1g9f3c-gcc-wrapper-7.3.0/bin/g++ -o Unified_cpp_dom_cache1.o -c -I/build/firefox-60.3.0/obj-x86_64-pc-linux-gnu/dist/stl_wrappers -I/build/firefox-60.3.0/obj-x86_64-pc-linux-gnu/dist/system_wrappers -include /build/firefox-60.3.0/config/gcc_hidden.h -DNDEBUG=1 -DTRIMMED=1 -DOS_POSIX=1 -DOS_LINUX=1 -DSTATIC_EXPORTABLE_JS_API -DMOZ_HAS_MOZGLUE -DMOZILLA_INTERNAL_API -DIMPL_LIBXUL -I/build/firefox-60.3.0/dom/cache -I/build/firefox-60.3.0/obj-x86_64-pc-linux-gnu/dom/cache -I/build/firefox-60.3.0/obj-x86_64-pc-linux-gnu/ipc/ipdl/_ipdlheaders -I/build/firefox-60.3.0/ipc/chromium/src -I/build/firefox-60.3.0/ipc/glue -I/build/firefox-60.3.0/obj-x86_64-pc-linux-gnu/dist/include -I/nix/store/bwgz69gc4rg6qslb30hbbw33ipmf1zcn-nspr-4.20-dev/include -I/nix/store/iyiivh80rga215nzmwsmakz1riam5ddk-nss-3.39-dev/include/nss -I/nix/store/lmv7cpljbqzbn0mxfpnk2knsm4c6bq12-pixman-0.34.0/include/pixman-1 -fPIC -DMOZILLA_CLIENT -include /build/firefox-60.3.0/obj-x86_64-pc-linux-gnu/mozilla-config.h -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -Wall -Wempty-body -Wignored-qualifiers -Woverloaded-virtual -Wpointer-arith -Wsign-compare -Wtype-limits -Wunreachable-code -Wwrite-strings -Wno-invalid-offsetof -Wc++1z-compat -Wduplicated-cond -Wimplicit-fallthrough -Wno-error=maybe-uninitialized -Wno-error=deprecated-declarations -Wno-error=array-bounds -Wno-error=free-nonheap-object -Wformat -Wformat-security -Wformat-overflow=2 -fno-sized-deallocation -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fno-exceptions -fno-strict-aliasing -fno-rtti -ffunction-sections -fdata-sections -fno-exceptions -fno-math-errno -pthread -pipe -I/nix/store/27pkx59vp8l32k8xq30fz4vbq3hspc59-icu4c-59.1-dev/include -g -freorder-blocks -O2 -fomit-frame-pointer -Wno-error=shadow  -MD -MP -MF .deps/Unified_cpp_dom_cache1.o.pp   /build/firefox-60.3.0/obj-x86_64-pc-linux-gnu/dom/cache/Unified_cpp_dom_cache1.cpp
building of '/nix/store/56cw79ck2lp0dvx1gfq64gwp2cklnww2-firefox-esr-unwrapped-60.3.0esr.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/bwnjsk1igq4l860p0jg7y6bly95qj9zr-firefox-60.3.0esr.drv': 1 dependencies couldn't be built
error: build of '/nix/store/bwnjsk1igq4l860p0jg7y6bly95qj9zr-firefox-60.3.0esr.drv' failed
```
