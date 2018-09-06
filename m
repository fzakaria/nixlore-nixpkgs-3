From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smenu: 0.9.13 -> 0.9.14
Date: Thu, 06 Sep 2018 19:34:03 +0000
Message-ID: <46189.c419215128@nixpkgs.nixlore.dev>
In-Reply-To: <46189@nixpkgs.nixlore.dev>
References: <46189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46189#issuecomment-419215128
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46189&attempt_id=9bca2e21-f5e2-424e-9dc3-80a9a4fcca0d)

Attempted: smenu

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7v9srgj43j6s8979d20d1fwbyymm433y-smenu-0.9.14
shrinking /nix/store/7v9srgj43j6s8979d20d1fwbyymm433y-smenu-0.9.14/bin/smenu
gzipping man pages under /nix/store/7v9srgj43j6s8979d20d1fwbyymm433y-smenu-0.9.14/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7v9srgj43j6s8979d20d1fwbyymm433y-smenu-0.9.14/bin
patching script interpreter paths in /nix/store/7v9srgj43j6s8979d20d1fwbyymm433y-smenu-0.9.14
checking for references to /build in /nix/store/7v9srgj43j6s8979d20d1fwbyymm433y-smenu-0.9.14...
/nix/store/7v9srgj43j6s8979d20d1fwbyymm433y-smenu-0.9.14
```
