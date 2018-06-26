From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Firefox 61
Date: Tue, 26 Jun 2018 23:44:54 +0000
Message-ID: <42631.c400497353@nixpkgs.nixlore.dev>
In-Reply-To: <42631@nixpkgs.nixlore.dev>
References: <42631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42631#issuecomment-400497353
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42631&attempt_id=0ab836c3-6980-488b-8bf0-b825cbb5cac9)

Attempted: firefoxPackages.firefox

Partial log (click to expand)
```
                     ^~~~
/nix/store/yz6kinf4ia19r1c14yirl6x4ciwgzk67-gcc-wrapper-7.3.0/bin/g++ -o Unified_cpp_js_src8.o -c -I/build/firefox-61.0/obj-x86_64-pc-linux-gnu/dist/system_wrappers -include /build/firefox-61.0/config/gcc_hidden.h -DNDEBUG=1 -DTRIMMED=1 -DENABLE_WASM_GLOBAL -DWASM_HUGE_MEMORY -DENABLE_SHARED_ARRAY_BUFFER -DEXPORT_JS_API -DJS_HAS_CTYPES '-DDLL_PREFIX="lib"' '-DDLL_SUFFIX=".so"' -DMOZ_HAS_MOZGLUE -I/build/firefox-61.0/js/src -I/build/firefox-61.0/obj-x86_64-pc-linux-gnu/js/src -I/build/firefox-61.0/obj-x86_64-pc-linux-gnu/dist/include -I/nix/store/ldf2jk9n7m90nmj23a5r09c1q15wcl2f-nspr-4.19-dev/include -fPIC -DMOZILLA_CLIENT -include /build/firefox-61.0/obj-x86_64-pc-linux-gnu/js/src/js-confdefs.h -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -Wall -Wempty-body -Wignored-qualifiers -Woverloaded-virtual -Wpointer-arith -Wsign-compare -Wtype-limits -Wunreachable-code -Wwrite-strings -Wno-invalid-offsetof -Wc++1z-compat -Wduplicated-cond -Wimplicit-fallthrough -Wno-error=maybe-uninitialized -Wno-error=deprecated-declarations -Wno-error=array-bounds -Wno-error=free-nonheap-object -Wformat -Wformat-security -Wformat-overflow=2 -Wno-noexcept-type -fno-sized-deallocation -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fno-rtti -ffunction-sections -fdata-sections -fno-exceptions -fno-math-errno -pthread -pipe -I/nix/store/2s3dnj7m9ak0sdxx4hwvi5md11qskf0n-icu4c-59.1-dev/include -g -freorder-blocks -O3 -fomit-frame-pointer -I/nix/store/2s3dnj7m9ak0sdxx4hwvi5md11qskf0n-icu4c-59.1-dev/include -I/nix/store/p2mffbw6fbx0jy1iyzxha5kqw58kirab-libffi-3.2.1-dev/include -Wno-shadow -Werror=format -fno-strict-aliasing  -MD -MP -MF .deps/Unified_cpp_js_src8.o.pp   /build/firefox-61.0/obj-x86_64-pc-linux-gnu/js/src/Unified_cpp_js_src8.cpp
/nix/store/yz6kinf4ia19r1c14yirl6x4ciwgzk67-gcc-wrapper-7.3.0/bin/g++ -o Unified_cpp_js_src9.o -c -I/build/firefox-61.0/obj-x86_64-pc-linux-gnu/dist/system_wrappers -include /build/firefox-61.0/config/gcc_hidden.h -DNDEBUG=1 -DTRIMMED=1 -DENABLE_WASM_GLOBAL -DWASM_HUGE_MEMORY -DENABLE_SHARED_ARRAY_BUFFER -DEXPORT_JS_API -DJS_HAS_CTYPES '-DDLL_PREFIX="lib"' '-DDLL_SUFFIX=".so"' -DMOZ_HAS_MOZGLUE -I/build/firefox-61.0/js/src -I/build/firefox-61.0/obj-x86_64-pc-linux-gnu/js/src -I/build/firefox-61.0/obj-x86_64-pc-linux-gnu/dist/include -I/nix/store/ldf2jk9n7m90nmj23a5r09c1q15wcl2f-nspr-4.19-dev/include -fPIC -DMOZILLA_CLIENT -include /build/firefox-61.0/obj-x86_64-pc-linux-gnu/js/src/js-confdefs.h -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -Wall -Wempty-body -Wignored-qualifiers -Woverloaded-virtual -Wpointer-arith -Wsign-compare -Wtype-limits -Wunreachable-code -Wwrite-strings -Wno-invalid-offsetof -Wc++1z-compat -Wduplicated-cond -Wimplicit-fallthrough -Wno-error=maybe-uninitialized -Wno-error=deprecated-declarations -Wno-error=array-bounds -Wno-error=free-nonheap-object -Wformat -Wformat-security -Wformat-overflow=2 -Wno-noexcept-type -fno-sized-deallocation -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fno-rtti -ffunction-sections -fdata-sections -fno-exceptions -fno-math-errno -pthread -pipe -I/nix/store/2s3dnj7m9ak0sdxx4hwvi5md11qskf0n-icu4c-59.1-dev/include -g -freorder-blocks -O3 -fomit-frame-pointer -I/nix/store/2s3dnj7m9ak0sdxx4hwvi5md11qskf0n-icu4c-59.1-dev/include -I/nix/store/p2mffbw6fbx0jy1iyzxha5kqw58kirab-libffi-3.2.1-dev/include -Wno-shadow -Werror=format -fno-strict-aliasing  -MD -MP -MF .deps/Unified_cpp_js_src9.o.pp   /build/firefox-61.0/obj-x86_64-pc-linux-gnu/js/src/Unified_cpp_js_src9.cpp
make[3]: Leaving directory '/build/firefox-61.0/obj-x86_64-pc-linux-gnu/js/src'
make[2]: Leaving directory '/build/firefox-61.0/obj-x86_64-pc-linux-gnu'
make[1]: *** [/build/firefox-61.0/config/recurse.mk:33: compile] Error 2
make[1]: Leaving directory '/build/firefox-61.0/obj-x86_64-pc-linux-gnu'
make: *** [/build/firefox-61.0/config/rules.mk:418: default] Error 2
builder for '/nix/store/akdb9ypv8zw43q7qvn6ffxhcl1ilm4zd-firefox-unwrapped-61.0.drv' failed with exit code 2
error: build of '/nix/store/akdb9ypv8zw43q7qvn6ffxhcl1ilm4zd-firefox-unwrapped-61.0.drv' failed
```
