From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iasl: 20180313 -> 20180508, temporary fix for upstream issue #387
Date: Wed, 16 May 2018 19:48:53 +0000
Message-ID: <40608.c389643608@nixpkgs.nixlore.dev>
In-Reply-To: <40608@nixpkgs.nixlore.dev>
References: <40608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40608#issuecomment-389643608
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40608&attempt_id=3adda72d-5ad3-47a5-8575-bd89885a2dca)

Attempted: iasl

Partial log (click to expand)
```

installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y1j2164fir52qvasvbwdlc9r8i3izpmq-iasl-20180508
shrinking /nix/store/y1j2164fir52qvasvbwdlc9r8i3izpmq-iasl-20180508/bin/iasl
strip is /nix/store/85wqgd5aj4g57g1fsrnmdbq4mf1kz957-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y1j2164fir52qvasvbwdlc9r8i3izpmq-iasl-20180508/bin
patching script interpreter paths in /nix/store/y1j2164fir52qvasvbwdlc9r8i3izpmq-iasl-20180508
checking for references to /build in /nix/store/y1j2164fir52qvasvbwdlc9r8i3izpmq-iasl-20180508...
/nix/store/y1j2164fir52qvasvbwdlc9r8i3izpmq-iasl-20180508
```
