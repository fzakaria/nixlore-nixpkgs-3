From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.12.0 -> 1.12.1
Date: Tue, 09 Oct 2018 11:09:08 +0000
Message-ID: <48103.c428152161@nixpkgs.nixlore.dev>
In-Reply-To: <48103@nixpkgs.nixlore.dev>
References: <48103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48103#issuecomment-428152161
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48103&attempt_id=ab4cbd14-3920-4f84-a10f-39393289f691)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/bibjbs34w2ildwiybp4mabaxm2dk7sl3-kubernetes-1.12.1-man
checking for references to /build in /nix/store/bibjbs34w2ildwiybp4mabaxm2dk7sl3-kubernetes-1.12.1-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/mwhcksl2m8hq7b2jj85752jvrxrpaabk-kubernetes-1.12.1-pause
shrinking /nix/store/mwhcksl2m8hq7b2jj85752jvrxrpaabk-kubernetes-1.12.1-pause/bin/pause
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mwhcksl2m8hq7b2jj85752jvrxrpaabk-kubernetes-1.12.1-pause/bin
patching script interpreter paths in /nix/store/mwhcksl2m8hq7b2jj85752jvrxrpaabk-kubernetes-1.12.1-pause
checking for references to /build in /nix/store/mwhcksl2m8hq7b2jj85752jvrxrpaabk-kubernetes-1.12.1-pause...
/nix/store/i8av2hv392yw3yvrv02xx9nfi7hyxl6a-kubernetes-1.12.1
```
