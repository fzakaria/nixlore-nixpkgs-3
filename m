From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird, thunderbird-bin: 60.3.0 -> 60.3.2
Date: Fri, 30 Nov 2018 15:05:33 +0000
Message-ID: <51280.c443231133@nixpkgs.nixlore.dev>
In-Reply-To: <51280@nixpkgs.nixlore.dev>
References: <51280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51280#issuecomment-443231133
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51280&attempt_id=ee328aec-8b1c-4ba7-8901-93a1fb77472e)

Attempted: thunderbird

The following builds were skipped because they don't evaluate on x86_64-linux: thunderbird-bin

Partial log (click to expand)
```
make[3]: Leaving directory '/build/objdir/dom/notification'
make[3]: Entering directory '/build/objdir/dom/security'
mkdir -p '.deps/'
/nix/store/kgspn0avgr5hmy64vzk5g9bqgv5fh2az-gcc-wrapper-7.3.0/bin/g++ -o Unified_cpp_dom_security0.o -c -I/build/objdir/dist/stl_wrappers -I/build/objdir/dist/system_wrappers -include /build/thunderbird-60.3.2/config/gcc_hidden.h -DNDEBUG=1 -DTRIMMED=1 -DOS_POSIX=1 -DOS_LINUX=1 -DSTATIC_EXPORTABLE_JS_API -DMOZ_HAS_MOZGLUE -DMOZILLA_INTERNAL_API -DIMPL_LIBXUL -I/build/thunderbird-60.3.2/dom/security -I/build/objdir/dom/security -I/build/objdir/ipc/ipdl/_ipdlheaders -I/build/thunderbird-60.3.2/ipc/chromium/src -I/build/thunderbird-60.3.2/ipc/glue -I/build/thunderbird-60.3.2/caps -I/build/thunderbird-60.3.2/docshell/base -I/build/thunderbird-60.3.2/netwerk/base -I/build/thunderbird-60.3.2/netwerk/protocol/data -I/build/objdir/dist/include -I/nix/store/a58n4lhbwcyrc09qxb5lr1m7jgg70f14-nspr-4.20-dev/include -I/nix/store/4dh7d7r2vhg82fh7b0q1myicz5940g1k-nss-3.39-dev/include/nss -I/nix/store/d7v2sjn5f0bl491ylwdjlbjr2xnq9vrf-pixman-0.34.0/include/pixman-1 -fPIC -DMOZILLA_CLIENT -include /build/objdir/mozilla-config.h -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -Wall -Wempty-body -Wignored-qualifiers -Woverloaded-virtual -Wpointer-arith -Wsign-compare -Wtype-limits -Wunreachable-code -Wwrite-strings -Wno-invalid-offsetof -Wc++1z-compat -Wduplicated-cond -Wimplicit-fallthrough -Wno-error=maybe-uninitialized -Wno-error=deprecated-declarations -Wno-error=array-bounds -Wno-error=free-nonheap-object -Wformat -Wformat-security -Wformat-overflow=2 -fno-sized-deallocation -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fno-exceptions -fno-strict-aliasing -fno-rtti -ffunction-sections -fdata-sections -fno-exceptions -fno-math-errno -pthread -pipe -I/nix/store/h43hbvf1h6g1wgmmc771sbnjmgjdhp7c-icu4c-59.1-dev/include -freorder-blocks -O2 -fomit-frame-pointer  -MD -MP -MF .deps/Unified_cpp_dom_security0.o.pp   /build/objdir/dom/security/Unified_cpp_dom_security0.cpp
make[3]: Leaving directory '/build/objdir/dom/midi'
make[3]: Entering directory '/build/objdir/dom/storage'
mkdir -p '.deps/'
/nix/store/kgspn0avgr5hmy64vzk5g9bqgv5fh2az-gcc-wrapper-7.3.0/bin/g++ -o Unified_cpp_dom_storage0.o -c -I/build/objdir/dist/stl_wrappers -I/build/objdir/dist/system_wrappers -include /build/thunderbird-60.3.2/config/gcc_hidden.h -DNDEBUG=1 -DTRIMMED=1 -DOS_POSIX=1 -DOS_LINUX=1 -DSTATIC_EXPORTABLE_JS_API -DMOZ_HAS_MOZGLUE -DMOZILLA_INTERNAL_API -DIMPL_LIBXUL -I/build/thunderbird-60.3.2/dom/storage -I/build/objdir/dom/storage -I/build/objdir/ipc/ipdl/_ipdlheaders -I/build/thunderbird-60.3.2/ipc/chromium/src -I/build/thunderbird-60.3.2/ipc/glue -I/build/thunderbird-60.3.2/dom/base -I/build/objdir/dist/include -I/nix/store/a58n4lhbwcyrc09qxb5lr1m7jgg70f14-nspr-4.20-dev/include -I/nix/store/4dh7d7r2vhg82fh7b0q1myicz5940g1k-nss-3.39-dev/include/nss -I/nix/store/d7v2sjn5f0bl491ylwdjlbjr2xnq9vrf-pixman-0.34.0/include/pixman-1 -fPIC -DMOZILLA_CLIENT -include /build/objdir/mozilla-config.h -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -Wall -Wempty-body -Wignored-qualifiers -Woverloaded-virtual -Wpointer-arith -Wsign-compare -Wtype-limits -Wunreachable-code -Wwrite-strings -Wno-invalid-offsetof -Wc++1z-compat -Wduplicated-cond -Wimplicit-fallthrough -Wno-error=maybe-uninitialized -Wno-error=deprecated-declarations -Wno-error=array-bounds -Wno-error=free-nonheap-object -Wformat -Wformat-security -Wformat-overflow=2 -fno-sized-deallocation -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fno-exceptions -fno-strict-aliasing -fno-rtti -ffunction-sections -fdata-sections -fno-exceptions -fno-math-errno -pthread -pipe -I/nix/store/h43hbvf1h6g1wgmmc771sbnjmgjdhp7c-icu4c-59.1-dev/include -freorder-blocks -O2 -fomit-frame-pointer  -MD -MP -MF .deps/Unified_cpp_dom_storage0.o.pp   /build/objdir/dom/storage/Unified_cpp_dom_storage0.cpp
building of '/nix/store/i4zcv5p7kkqqq50866ihjdrz28yp18yv-thunderbird-60.3.2.drv' timed out after 1800 seconds
error: build of '/nix/store/i4zcv5p7kkqqq50866ihjdrz28yp18yv-thunderbird-60.3.2.drv' failed
```
