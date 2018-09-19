From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] i7z: 0.27.2 -> 0.27.3, cleanup, various fixes, maintained fork, qt5
Date: Wed, 19 Sep 2018 19:33:59 +0000
Message-ID: <46910.c422930810@nixpkgs.nixlore.dev>
In-Reply-To: <46910@nixpkgs.nixlore.dev>
References: <46910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46910#issuecomment-422930810
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46910&attempt_id=35da6f1b-1c9f-4478-9b1c-c5a67726872a)

Attempted: i7z

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l78iq3725kk5x8m43c7bg302nmhhzppy-i7z-0.27.3
shrinking /nix/store/l78iq3725kk5x8m43c7bg302nmhhzppy-i7z-0.27.3/sbin/i7z
gzipping man pages under /nix/store/l78iq3725kk5x8m43c7bg302nmhhzppy-i7z-0.27.3/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l78iq3725kk5x8m43c7bg302nmhhzppy-i7z-0.27.3/sbin
patching script interpreter paths in /nix/store/l78iq3725kk5x8m43c7bg302nmhhzppy-i7z-0.27.3
checking for references to /build in /nix/store/l78iq3725kk5x8m43c7bg302nmhhzppy-i7z-0.27.3...
moving /nix/store/l78iq3725kk5x8m43c7bg302nmhhzppy-i7z-0.27.3/sbin/* to /nix/store/l78iq3725kk5x8m43c7bg302nmhhzppy-i7z-0.27.3/bin
/nix/store/l78iq3725kk5x8m43c7bg302nmhhzppy-i7z-0.27.3
```
