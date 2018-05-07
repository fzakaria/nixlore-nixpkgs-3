From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lynis: 2.6.3 -> 2.6.4
Date: Mon, 07 May 2018 09:23:38 +0000
Message-ID: <40092.c387009584@nixpkgs.nixlore.dev>
In-Reply-To: <40092@nixpkgs.nixlore.dev>
References: <40092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40092#issuecomment-387009584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40092&attempt_id=47c5e6a0-d6e1-4b0d-a6c6-f8060fe1533d)

Attempted: lynis

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6z5szmm4m9jix1062zrp1m556g75lbwf-lynis-2.6.4
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6z5szmm4m9jix1062zrp1m556g75lbwf-lynis-2.6.4/bin
patching script interpreter paths in /nix/store/6z5szmm4m9jix1062zrp1m556g75lbwf-lynis-2.6.4
/nix/store/6z5szmm4m9jix1062zrp1m556g75lbwf-lynis-2.6.4/bin/.lynis-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/6z5szmm4m9jix1062zrp1m556g75lbwf-lynis-2.6.4...
/nix/store/6z5szmm4m9jix1062zrp1m556g75lbwf-lynis-2.6.4
```
