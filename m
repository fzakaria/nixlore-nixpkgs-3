From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] delve: 1.0.0 -> 1.1.0
Date: Fri, 28 Sep 2018 17:57:11 +0000
Message-ID: <47463.c425517164@nixpkgs.nixlore.dev>
In-Reply-To: <47463@nixpkgs.nixlore.dev>
References: <47463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47463#issuecomment-425517164
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47463&attempt_id=5e7788dd-f453-417a-8e40-96d31af661f1)

Attempted: delve

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y4snvl1fyy1yb58vyhc9hw5rnkwxi5ys-delve-1.1.0-bin
shrinking /nix/store/y4snvl1fyy1yb58vyhc9hw5rnkwxi5ys-delve-1.1.0-bin/bin/dlv
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y4snvl1fyy1yb58vyhc9hw5rnkwxi5ys-delve-1.1.0-bin/bin
patching script interpreter paths in /nix/store/y4snvl1fyy1yb58vyhc9hw5rnkwxi5ys-delve-1.1.0-bin
checking for references to /build in /nix/store/y4snvl1fyy1yb58vyhc9hw5rnkwxi5ys-delve-1.1.0-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/y4snvl1fyy1yb58vyhc9hw5rnkwxi5ys-delve-1.1.0-bin
```
