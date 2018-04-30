From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gperftools: 2.6.1 -> 2.6.3
Date: Mon, 30 Apr 2018 06:56:45 +0000
Message-ID: <36572.c385324352@nixpkgs.nixlore.dev>
In-Reply-To: <36572@nixpkgs.nixlore.dev>
References: <36572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36572#issuecomment-385324352
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36572&attempt_id=332a66cc-1ae7-42d7-a438-d46cf4a6a88b)

Attempted: gperftools

Partial log (click to expand)
```
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c -m 644 src/gperftools/stacktrace.h src/gperftools/malloc_hook.h src/gperftools/malloc_hook_c.h src/gperftools/malloc_extension.h src/gperftools/malloc_extension_c.h src/gperftools/nallocx.h src/gperftools/heap-profiler.h src/gperftools/heap-checker.h src/gperftools/profiler.h '/nix/store/95a2p304va03m7kvj88npmdm8z9qfin2-gperftools-2.6.3/include/gperftools'
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/mkdir -p '/nix/store/95a2p304va03m7kvj88npmdm8z9qfin2-gperftools-2.6.3/lib/pkgconfig'
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c -m 644 libtcmalloc.pc libtcmalloc_minimal.pc libtcmalloc_debug.pc libtcmalloc_minimal_debug.pc libprofiler.pc '/nix/store/95a2p304va03m7kvj88npmdm8z9qfin2-gperftools-2.6.3/lib/pkgconfig'
make[1]: Leaving directory '/private/tmp/nix-build-gperftools-2.6.3.drv-0/gperftools-2.6.3'
post-installation fixup
gzipping man pages under /nix/store/95a2p304va03m7kvj88npmdm8z9qfin2-gperftools-2.6.3/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/95a2p304va03m7kvj88npmdm8z9qfin2-gperftools-2.6.3/lib  /nix/store/95a2p304va03m7kvj88npmdm8z9qfin2-gperftools-2.6.3/bin
patching script interpreter paths in /nix/store/95a2p304va03m7kvj88npmdm8z9qfin2-gperftools-2.6.3
/nix/store/95a2p304va03m7kvj88npmdm8z9qfin2-gperftools-2.6.3
```
