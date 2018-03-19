From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.6.8 -> 1.7.0
Date: Mon, 19 Mar 2018 07:29:50 +0000
Message-ID: <37340.c374122892@nixpkgs.nixlore.dev>
In-Reply-To: <37340@nixpkgs.nixlore.dev>
References: <37340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37340#issuecomment-374122892
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37340&attempt_id=47246ad2-9190-4e1e-a35d-1e0c9619dfb6)

Attempted: unbound

Partial log (click to expand)
```
strip is /nix/store/ijmisi52n5wbwybg5ldysa6af01zy5dl-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dfcbzqvm3ajiqm06yk3i8hjspy154902-unbound-1.7.0-lib/lib
patching script interpreter paths in /nix/store/dfcbzqvm3ajiqm06yk3i8hjspy154902-unbound-1.7.0-lib
checking for references to /build in /nix/store/dfcbzqvm3ajiqm06yk3i8hjspy154902-unbound-1.7.0-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/bxsr8a7w8z9h8maa9dpgdkam2pahc11q-unbound-1.7.0-man
gzipping man pages under /nix/store/bxsr8a7w8z9h8maa9dpgdkam2pahc11q-unbound-1.7.0-man/share/man/
strip is /nix/store/ijmisi52n5wbwybg5ldysa6af01zy5dl-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/bxsr8a7w8z9h8maa9dpgdkam2pahc11q-unbound-1.7.0-man
checking for references to /build in /nix/store/bxsr8a7w8z9h8maa9dpgdkam2pahc11q-unbound-1.7.0-man...
/nix/store/zx1xjd2rir49q8g2hwf42m5mw8wcidbj-unbound-1.7.0
```
