From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helmfile: update from 0.19.0 to 0.40.1
Date: Tue, 09 Oct 2018 22:30:13 +0000
Message-ID: <48100.c428375352@nixpkgs.nixlore.dev>
In-Reply-To: <48100@nixpkgs.nixlore.dev>
References: <48100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48100#issuecomment-428375352
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48100&attempt_id=056c94ae-5fea-41e3-9a58-23d4a0223588)

Attempted: helmfile

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/izzrx0clkzdbsnlyl6g0anb9066ysbd6-helmfile-0.40.1-bin
shrinking /nix/store/izzrx0clkzdbsnlyl6g0anb9066ysbd6-helmfile-0.40.1-bin/bin/.helmfile-wrapped
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/izzrx0clkzdbsnlyl6g0anb9066ysbd6-helmfile-0.40.1-bin/bin
patching script interpreter paths in /nix/store/izzrx0clkzdbsnlyl6g0anb9066ysbd6-helmfile-0.40.1-bin
checking for references to /build in /nix/store/izzrx0clkzdbsnlyl6g0anb9066ysbd6-helmfile-0.40.1-bin...
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
/nix/store/izzrx0clkzdbsnlyl6g0anb9066ysbd6-helmfile-0.40.1-bin
```
