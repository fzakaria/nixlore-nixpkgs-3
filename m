From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrk: 4.0.2 -> 4.1.0
Date: Wed, 28 Feb 2018 18:17:37 +0000
Message-ID: <36093.c369332192@nixpkgs.nixlore.dev>
In-Reply-To: <36093@nixpkgs.nixlore.dev>
References: <36093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36093#issuecomment-369332192
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36093&attempt_id=a1671a5a-6c72-41c8-86aa-8787a3941e76)

Partial log (click to expand)
```
LINK wrk
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j8s48ijzb32bky0xxcllrmf3fakv90qc-wrk-4.1.0
shrinking /nix/store/j8s48ijzb32bky0xxcllrmf3fakv90qc-wrk-4.1.0/bin/wrk
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/j8s48ijzb32bky0xxcllrmf3fakv90qc-wrk-4.1.0/bin
patching script interpreter paths in /nix/store/j8s48ijzb32bky0xxcllrmf3fakv90qc-wrk-4.1.0
checking for references to /build in /nix/store/j8s48ijzb32bky0xxcllrmf3fakv90qc-wrk-4.1.0...
/nix/store/j8s48ijzb32bky0xxcllrmf3fakv90qc-wrk-4.1.0
```
