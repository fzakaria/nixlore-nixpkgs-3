From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix androidndk "ensure unaffected test"
Date: Wed, 01 Aug 2018 20:29:55 +0000
Message-ID: <44308.c409711680@nixpkgs.nixlore.dev>
In-Reply-To: <44308@nixpkgs.nixlore.dev>
References: <44308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44308#issuecomment-409711680
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44308&attempt_id=2c640955-66db-4f5a-9704-9916469cd85a)

Attempted: libapparmor, libgcrypt, libtasn1, llvm, lzip

Partial log (click to expand)
```
shrinking /nix/store/z2jhy8mxi91cx599xbynn7gni82x13pq-llvm-5.0.2-lib/lib/libLLVM-5.0.so
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z2jhy8mxi91cx599xbynn7gni82x13pq-llvm-5.0.2-lib/lib
patching script interpreter paths in /nix/store/z2jhy8mxi91cx599xbynn7gni82x13pq-llvm-5.0.2-lib
checking for references to /build in /nix/store/z2jhy8mxi91cx599xbynn7gni82x13pq-llvm-5.0.2-lib...
/nix/store/hqhbp8nr4k1g5yn4wn0xs58l50zj77x3-libapparmor-2.12.0
/nix/store/xfp8hwvfm1wfni0rzpqf1f7mc6n5ryc2-libgcrypt-1.8.3
/nix/store/99jf5qs69pm3ba8jz8hy8lqkvvcx1lzb-libtasn1-4.13
/nix/store/a30m2am2skplnh4rxrwv3zdpqxi6sy5f-llvm-5.0.2
/nix/store/03xb5g4bnbprjy7xzw0lxabxj86rxrz8-lzip-1.20
```
