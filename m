From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxPackages.tor-browser: 8.0.2 -> 8.0.3
Date: Mon, 29 Oct 2018 10:26:29 +0000
Message-ID: <49173.c433859657@nixpkgs.nixlore.dev>
In-Reply-To: <49173@nixpkgs.nixlore.dev>
References: <49173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49173#issuecomment-433859657
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49173&attempt_id=730c68c5-b02f-47be-87cb-58c6705ff1ad)

Attempted: firefoxPackages.tor-browser

Partial log (click to expand)
```
/build/tor-browser/obj-x86_64-pc-linux-gnu/_virtualenv/bin/python /build/tor-browser/config/expandlibs_gen.py -o libcaps.a.desc BasePrincipal.o Unified_cpp_caps0.o
make[3]: Leaving directory '/build/tor-browser/obj-x86_64-pc-linux-gnu/caps'
make[3]: Entering directory '/build/tor-browser/obj-x86_64-pc-linux-gnu/parser/htmlparser'
mkdir -p '.deps/'
/nix/store/10yq7kwlvbc6h658izmrlsspry1g9f3c-gcc-wrapper-7.3.0/bin/g++ -o Unified_cpp_parser_htmlparser0.o -c -I/build/tor-browser/obj-x86_64-pc-linux-gnu/dist/stl_wrappers -I/build/tor-browser/obj-x86_64-pc-linux-gnu/dist/system_wrappers -include /build/tor-browser/config/gcc_hidden.h -DNDEBUG=1 -DTRIMMED=1 -DSTATIC_EXPORTABLE_JS_API -DMOZ_HAS_MOZGLUE -DMOZILLA_INTERNAL_API -DIMPL_LIBXUL -I/build/tor-browser/parser/htmlparser -I/build/tor-browser/obj-x86_64-pc-linux-gnu/parser/htmlparser -I/build/tor-browser/obj-x86_64-pc-linux-gnu/dist/include -I/build/tor-browser/obj-x86_64-pc-linux-gnu/dist/include/nspr -I/build/tor-browser/obj-x86_64-pc-linux-gnu/dist/include/nss -I/nix/store/lmv7cpljbqzbn0mxfpnk2knsm4c6bq12-pixman-0.34.0/include/pixman-1 -fPIC -DMOZILLA_CLIENT -include /build/tor-browser/obj-x86_64-pc-linux-gnu/mozilla-config.h -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -Wall -Wempty-body -Wignored-qualifiers -Woverloaded-virtual -Wpointer-arith -Wsign-compare -Wtype-limits -Wunreachable-code -Wwrite-strings -Wno-invalid-offsetof -Wc++1z-compat -Wduplicated-cond -Wimplicit-fallthrough -Wno-error=maybe-uninitialized -Wno-error=deprecated-declarations -Wno-error=array-bounds -Wno-error=free-nonheap-object -Wformat -Wformat-security -Wformat-overflow=2 -fno-sized-deallocation -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fno-exceptions -fno-strict-aliasing -fno-rtti -ffunction-sections -fdata-sections -fno-exceptions -fno-math-errno -pthread -pipe -I/nix/store/27pkx59vp8l32k8xq30fz4vbq3hspc59-icu4c-59.1-dev/include -g -freorder-blocks -O2 -fomit-frame-pointer -Wno-error=shadow  -MD -MP -MF .deps/Unified_cpp_parser_htmlparser0.o.pp   /build/tor-browser/obj-x86_64-pc-linux-gnu/parser/htmlparser/Unified_cpp_parser_htmlparser0.cpp
make[3]: Entering directory '/build/tor-browser/obj-x86_64-pc-linux-gnu/parser/xml'
mkdir -p '.deps/'
/nix/store/10yq7kwlvbc6h658izmrlsspry1g9f3c-gcc-wrapper-7.3.0/bin/g++ -o Unified_cpp_parser_xml0.o -c -I/build/tor-browser/obj-x86_64-pc-linux-gnu/dist/stl_wrappers -I/build/tor-browser/obj-x86_64-pc-linux-gnu/dist/system_wrappers -include /build/tor-browser/config/gcc_hidden.h -DNDEBUG=1 -DTRIMMED=1 -DSTATIC_EXPORTABLE_JS_API -DMOZ_HAS_MOZGLUE -DMOZILLA_INTERNAL_API -DIMPL_LIBXUL -I/build/tor-browser/parser/xml -I/build/tor-browser/obj-x86_64-pc-linux-gnu/parser/xml -I/build/tor-browser/obj-x86_64-pc-linux-gnu/dist/include -I/build/tor-browser/obj-x86_64-pc-linux-gnu/dist/include/nspr -I/build/tor-browser/obj-x86_64-pc-linux-gnu/dist/include/nss -I/nix/store/lmv7cpljbqzbn0mxfpnk2knsm4c6bq12-pixman-0.34.0/include/pixman-1 -fPIC -DMOZILLA_CLIENT -include /build/tor-browser/obj-x86_64-pc-linux-gnu/mozilla-config.h -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -Wall -Wempty-body -Wignored-qualifiers -Woverloaded-virtual -Wpointer-arith -Wsign-compare -Wtype-limits -Wunreachable-code -Wwrite-strings -Wno-invalid-offsetof -Wc++1z-compat -Wduplicated-cond -Wimplicit-fallthrough -Wno-error=maybe-uninitialized -Wno-error=deprecated-declarations -Wno-error=array-bounds -Wno-error=free-nonheap-object -Wformat -Wformat-security -Wformat-overflow=2 -fno-sized-deallocation -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fno-exceptions -fno-strict-aliasing -fno-rtti -ffunction-sections -fdata-sections -fno-exceptions -fno-math-errno -pthread -pipe -I/nix/store/27pkx59vp8l32k8xq30fz4vbq3hspc59-icu4c-59.1-dev/include -g -freorder-blocks -O2 -fomit-frame-pointer  -MD -MP -MF .deps/Unified_cpp_parser_xml0.o.pp   /build/tor-browser/obj-x86_64-pc-linux-gnu/parser/xml/Unified_cpp_parser_xml0.cpp
building of '/nix/store/506bifjy2781qwvp2s7cfvm96g71lh0p-tor-browser-unwrapped-8.0.3.drv' timed out after 1800 seconds
error: build of '/nix/store/506bifjy2781qwvp2s7cfvm96g71lh0p-tor-browser-unwrapped-8.0.3.drv' failed
```
