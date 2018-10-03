From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guake: 3.3.2 -> 3.4.0
Date: Wed, 03 Oct 2018 19:37:55 +0000
Message-ID: <47795.c426771102@nixpkgs.nixlore.dev>
In-Reply-To: <47795@nixpkgs.nixlore.dev>
References: <47795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47795#issuecomment-426771102
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47795&attempt_id=3245a99b-2207-490e-a38a-e9166eefd63b)

Attempted: guake

Partial log (click to expand)
```
post-installation fixup
Wrapping program /nix/store/23x6qb2zzqrs3hy2sfi3wwzzry96fvbm-guake-3.4.0/bin/guake-toggle
Wrapping program /nix/store/23x6qb2zzqrs3hy2sfi3wwzzry96fvbm-guake-3.4.0/bin/guake
shrinking RPATHs of ELF executables and libraries in /nix/store/23x6qb2zzqrs3hy2sfi3wwzzry96fvbm-guake-3.4.0
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/23x6qb2zzqrs3hy2sfi3wwzzry96fvbm-guake-3.4.0/lib  /nix/store/23x6qb2zzqrs3hy2sfi3wwzzry96fvbm-guake-3.4.0/bin
patching script interpreter paths in /nix/store/23x6qb2zzqrs3hy2sfi3wwzzry96fvbm-guake-3.4.0
checking for references to /build in /nix/store/23x6qb2zzqrs3hy2sfi3wwzzry96fvbm-guake-3.4.0...
wrapping `/nix/store/23x6qb2zzqrs3hy2sfi3wwzzry96fvbm-guake-3.4.0/bin/.guake-toggle-wrapped'...
wrapping `/nix/store/23x6qb2zzqrs3hy2sfi3wwzzry96fvbm-guake-3.4.0/bin/.guake-wrapped'...
```
