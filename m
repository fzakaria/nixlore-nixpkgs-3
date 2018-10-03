From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inadyn: 2.4 -> 2.5
Date: Wed, 03 Oct 2018 17:41:41 +0000
Message-ID: <47784.c426729699@nixpkgs.nixlore.dev>
In-Reply-To: <47784@nixpkgs.nixlore.dev>
References: <47784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47784#issuecomment-426729699
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47784&attempt_id=97f269e0-0940-47e3-b770-98e62aaefb0f)

Attempted: inadyn

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hqfi8mi2yfnk1wyv2bg7yrdgdfrwzz8d-inadyn-2.5
shrinking /nix/store/hqfi8mi2yfnk1wyv2bg7yrdgdfrwzz8d-inadyn-2.5/sbin/inadyn
gzipping man pages under /nix/store/hqfi8mi2yfnk1wyv2bg7yrdgdfrwzz8d-inadyn-2.5/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hqfi8mi2yfnk1wyv2bg7yrdgdfrwzz8d-inadyn-2.5/sbin
patching script interpreter paths in /nix/store/hqfi8mi2yfnk1wyv2bg7yrdgdfrwzz8d-inadyn-2.5
checking for references to /build in /nix/store/hqfi8mi2yfnk1wyv2bg7yrdgdfrwzz8d-inadyn-2.5...
moving /nix/store/hqfi8mi2yfnk1wyv2bg7yrdgdfrwzz8d-inadyn-2.5/sbin/* to /nix/store/hqfi8mi2yfnk1wyv2bg7yrdgdfrwzz8d-inadyn-2.5/bin
/nix/store/hqfi8mi2yfnk1wyv2bg7yrdgdfrwzz8d-inadyn-2.5
```
