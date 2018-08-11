From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird, thunderbird-bin: 52.9.1 -> 60.0
Date: Sat, 11 Aug 2018 14:24:30 +0000
Message-ID: <44603.c412278300@nixpkgs.nixlore.dev>
In-Reply-To: <44603@nixpkgs.nixlore.dev>
References: <44603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44603#issuecomment-412278300
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44603&attempt_id=e2de3b1b-526d-4e08-9f54-8a49aba93ac9)

Attempted: thunderbird

The following builds were skipped because they don't evaluate on x86_64-linux: thunderbird-bin

Partial log (click to expand)
```
make[3]: Leaving directory '/build/objdir/dom/xslt/xslt'
make[3]: Entering directory '/build/objdir/dom/performance'
mkdir -p '.deps/'
/nix/store/jlbpa06dm81jvbb9jklf5dgvxxad6lgd-gcc-wrapper-7.3.0/bin/g++ -o Unified_cpp_dom_performance0.o -c -I/build/objdir/dist/stl_wrappers -I/build/objdir/dist/system_wrappers -include /build/thunderbird-60.0/config/gcc_hidden.h -DNDEBUG=1 -DTRIMMED=1 -DSTATIC_EXPORTABLE_JS_API -DMOZ_HAS_MOZGLUE -DMOZILLA_INTERNAL_API -DIMPL_LIBXUL -I/build/thunderbird-60.0/dom/performance -I/build/objdir/dom/performance -I/build/objdir/dist/include -I/nix/store/swx05x4p896z3r2nq1ks5rnv4jgcq3r0-nspr-4.19-dev/include -I/nix/store/w38dc6h0cnd4k3yc2bngc1jia4kf2yyp-nss-3.38-dev/include/nss -I/nix/store/c0mlsv9rv1i9nrzxkjlkfrmc9fwl9syn-pixman-0.34.0/include/pixman-1 -fPIC -DMOZILLA_CLIENT -include /build/objdir/mozilla-config.h -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -Wall -Wempty-body -Wignored-qualifiers -Woverloaded-virtual -Wpointer-arith -Wsign-compare -Wtype-limits -Wunreachable-code -Wwrite-strings -Wno-invalid-offsetof -Wc++1z-compat -Wduplicated-cond -Wimplicit-fallthrough -Wno-error=maybe-uninitialized -Wno-error=deprecated-declarations -Wno-error=array-bounds -Wno-error=free-nonheap-object -Wformat -Wformat-security -Wformat-overflow=2 -fno-sized-deallocation -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fno-exceptions -fno-strict-aliasing -fno-rtti -ffunction-sections -fdata-sections -fno-exceptions -fno-math-errno -pthread -pipe -I/nix/store/mpayk2qxxnjzg9imiixbfg7zcqjjpy9m-icu4c-59.1-dev/include -freorder-blocks -O2 -fomit-frame-pointer  -MD -MP -MF .deps/Unified_cpp_dom_performance0.o.pp   /build/objdir/dom/performance/Unified_cpp_dom_performance0.cpp
libdom_u2f.a.desc
rm -f libdom_u2f.a
/build/objdir/_virtualenv/bin/python /build/thunderbird-60.0/config/expandlibs_gen.py -o libdom_u2f.a.desc Unified_cpp_dom_u2f0.o
make[3]: Leaving directory '/build/objdir/dom/u2f'
building of '/nix/store/1lnaj9408byrlcg6y6mzn5njqplihvgq-thunderbird-60.0.drv' timed out after 1800 seconds
error: build of '/nix/store/1lnaj9408byrlcg6y6mzn5njqplihvgq-thunderbird-60.0.drv' failed
```
