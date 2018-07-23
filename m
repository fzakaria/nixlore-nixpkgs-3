From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotop: works on non-Linux Unixes
Date: Mon, 23 Jul 2018 12:52:14 +0000
Message-ID: <44006.c407047235@nixpkgs.nixlore.dev>
In-Reply-To: <44006@nixpkgs.nixlore.dev>
References: <44006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44006#issuecomment-407047235
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44006&attempt_id=dd5a87e3-abb7-45ff-9512-4988b8212f56)

Attempted: gotop

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jmgs55v937jhlsck37q80rdjp4r2y384-gotop-1.2.9-bin
shrinking /nix/store/jmgs55v937jhlsck37q80rdjp4r2y384-gotop-1.2.9-bin/bin/gotop
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jmgs55v937jhlsck37q80rdjp4r2y384-gotop-1.2.9-bin/bin
patching script interpreter paths in /nix/store/jmgs55v937jhlsck37q80rdjp4r2y384-gotop-1.2.9-bin
checking for references to /build in /nix/store/jmgs55v937jhlsck37q80rdjp4r2y384-gotop-1.2.9-bin...
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
/nix/store/jmgs55v937jhlsck37q80rdjp4r2y384-gotop-1.2.9-bin
```
