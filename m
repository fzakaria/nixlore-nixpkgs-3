From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paxctl: Fix darwin and cross and use for linux cross for 18.09
Date: Wed, 26 Sep 2018 19:34:23 +0000
Message-ID: <47399.c424842283@nixpkgs.nixlore.dev>
In-Reply-To: <47399@nixpkgs.nixlore.dev>
References: <47399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47399#issuecomment-424842283
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47399&attempt_id=4f564dce-17ec-4e9c-9c78-f450896a0d83)

Attempted: paxctl

Partial log (click to expand)
```
make[5]: Leaving directory '/build/build/x86_64-unknown-linux-gnu/libgomp/testsuite'
make[5]: Entering directory '/build/build/x86_64-unknown-linux-gnu/libgomp'
makeinfo --split-size=5000000 --split-size=5000000 --split-size=5000000  -I ../../../gcc-7.3.0/libgomp/../gcc/doc/include -I ../../../gcc-7.3.0/libgomp -o libgomp.info ../../../gcc-7.3.0/libgomp/libgomp.texi
Unescaped left brace in regex is deprecated here (and will be fatal in Perl 5.32), passed through in regex; marked by <-- HERE in m/^\s+@([[:alnum:]][[:alnum:]\-]*)({ <-- HERE })?\s*/ at /nix/store/bm8cm2a2hgnvhcar1nrvzs71gg8r56q0-texinfo-6.5/share/texinfo/Texinfo/Parser.pm line 5481.
Unescaped left brace in regex is deprecated here (and will be fatal in Perl 5.32), passed through in regex; marked by <-- HERE in m/^\s+@([[:alnum:]][[:alnum:]\-]*)({ <-- HERE })?\s*(\@(c|comment)((\@|\s+).*)?)?/ at /nix/store/bm8cm2a2hgnvhcar1nrvzs71gg8r56q0-texinfo-6.5/share/texinfo/Texinfo/Parser.pm line 5485.
building of '/nix/store/1kqi839fkyx8y4whg8xnyqc96xlvli0y-gcc-7.3.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/dccdq5sbnv4pzzxly7733wcfgjlk9hm0-bootstrap-stage4-gcc-wrapper-7.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ll0cb8rw1w8r9wqra3477vydld1lbqg3-bootstrap-stage4-stdenv-linux.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5lvc9h696z8qsq7gkyrwjk3q5jl05yv7-paxctl-0.9.drv': 1 dependencies couldn't be built
error: build of '/nix/store/5lvc9h696z8qsq7gkyrwjk3q5jl05yv7-paxctl-0.9.drv' failed
```
