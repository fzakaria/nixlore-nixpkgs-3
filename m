From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uftp: 4.9.4 -> 4.9.5
Date: Wed, 28 Feb 2018 18:02:12 +0000
Message-ID: <36073.c369327380@nixpkgs.nixlore.dev>
In-Reply-To: <36073@nixpkgs.nixlore.dev>
References: <36073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36073#issuecomment-369327380
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36073&attempt_id=b8e5c8e6-6915-4d9c-b565-8f2f6325a966)

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3b2dm5cl0gnb69hsqjj72xy8sjb3iyxl-uftp-4.9.5/bin
patching script interpreter paths in /nix/store/3b2dm5cl0gnb69hsqjj72xy8sjb3iyxl-uftp-4.9.5
checking for references to /build in /nix/store/3b2dm5cl0gnb69hsqjj72xy8sjb3iyxl-uftp-4.9.5...
shrinking RPATHs of ELF executables and libraries in /nix/store/1qpn7q0hxs110cx35jcwamqq9y6mpvvq-uftp-4.9.5-man
gzipping man pages under /nix/store/1qpn7q0hxs110cx35jcwamqq9y6mpvvq-uftp-4.9.5-man/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/1qpn7q0hxs110cx35jcwamqq9y6mpvvq-uftp-4.9.5-man
checking for references to /build in /nix/store/1qpn7q0hxs110cx35jcwamqq9y6mpvvq-uftp-4.9.5-man...
/nix/store/3b2dm5cl0gnb69hsqjj72xy8sjb3iyxl-uftp-4.9.5
```
