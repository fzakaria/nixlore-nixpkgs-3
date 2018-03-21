From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.twm: 1.0.9 -> 1.0.10
Date: Wed, 21 Mar 2018 13:56:39 +0000
Message-ID: <37550.c374945200@nixpkgs.nixlore.dev>
In-Reply-To: <37550@nixpkgs.nixlore.dev>
References: <37550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37550#issuecomment-374945200
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37550&attempt_id=5c5dfb0c-e34f-4b30-bdfb-cdc8ec62ce95)

Attempted: xorg.twm

Partial log (click to expand)
```
propagating requisites
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f6cvaw5s0897vn2h6bgrfmnbsxwg4m0m-twm-1.0.10
shrinking /nix/store/f6cvaw5s0897vn2h6bgrfmnbsxwg4m0m-twm-1.0.10/bin/twm
gzipping man pages under /nix/store/f6cvaw5s0897vn2h6bgrfmnbsxwg4m0m-twm-1.0.10/share/man/
strip is /nix/store/ijmisi52n5wbwybg5ldysa6af01zy5dl-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/f6cvaw5s0897vn2h6bgrfmnbsxwg4m0m-twm-1.0.10/bin
patching script interpreter paths in /nix/store/f6cvaw5s0897vn2h6bgrfmnbsxwg4m0m-twm-1.0.10
checking for references to /build in /nix/store/f6cvaw5s0897vn2h6bgrfmnbsxwg4m0m-twm-1.0.10...
/nix/store/f6cvaw5s0897vn2h6bgrfmnbsxwg4m0m-twm-1.0.10
```
