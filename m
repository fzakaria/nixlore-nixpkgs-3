From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uftp: 4.9.4 -> 4.9.5
Date: Wed, 28 Feb 2018 05:03:02 +0000
Message-ID: <36073.c369122537@nixpkgs.nixlore.dev>
In-Reply-To: <36073@nixpkgs.nixlore.dev>
References: <36073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36073#issuecomment-369122537
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36073&attempt_id=0c5c1776-7ba2-451b-ac3a-1d5eb9ed0f91)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/d88xbp1gzaf2jllb4k3mclrghgm0yp10-uftp-4.9.5/bin 
patching script interpreter paths in /nix/store/d88xbp1gzaf2jllb4k3mclrghgm0yp10-uftp-4.9.5
checking for references to /tmp/nix-build-uftp-4.9.5.drv-0 in /nix/store/d88xbp1gzaf2jllb4k3mclrghgm0yp10-uftp-4.9.5...
shrinking RPATHs of ELF executables and libraries in /nix/store/jw8l2vn4flnj7vrxvg54crvrygrgzfvp-uftp-4.9.5-man
gzipping man pages under /nix/store/jw8l2vn4flnj7vrxvg54crvrygrgzfvp-uftp-4.9.5-man/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/jw8l2vn4flnj7vrxvg54crvrygrgzfvp-uftp-4.9.5-man
checking for references to /tmp/nix-build-uftp-4.9.5.drv-0 in /nix/store/jw8l2vn4flnj7vrxvg54crvrygrgzfvp-uftp-4.9.5-man...
/nix/store/d88xbp1gzaf2jllb4k3mclrghgm0yp10-uftp-4.9.5
```
