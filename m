From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgsf: 1.14.41 -> 1.14.42
Date: Tue, 27 Feb 2018 05:48:27 +0000
Message-ID: <35772.c368755287@nixpkgs.nixlore.dev>
In-Reply-To: <35772@nixpkgs.nixlore.dev>
References: <35772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35772#issuecomment-368755287
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35772&attempt_id=cff7500a-5c21-4e35-893b-2fa27f06a180)

Partial log (click to expand)
```
gzipping man pages under /nix/store/r5m45cyq4pdbqf6a3fal3x7dgy69hqiv-libgsf-1.14.42/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/r5m45cyq4pdbqf6a3fal3x7dgy69hqiv-libgsf-1.14.42/lib  /nix/store/r5m45cyq4pdbqf6a3fal3x7dgy69hqiv-libgsf-1.14.42/bin 
patching script interpreter paths in /nix/store/r5m45cyq4pdbqf6a3fal3x7dgy69hqiv-libgsf-1.14.42
checking for references to /tmp/nix-build-libgsf-1.14.42.drv-0 in /nix/store/r5m45cyq4pdbqf6a3fal3x7dgy69hqiv-libgsf-1.14.42...
shrinking RPATHs of ELF executables and libraries in /nix/store/9vxz78rn0lv1kbl6hnmw8zc4sm4z574q-libgsf-1.14.42-dev
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9vxz78rn0lv1kbl6hnmw8zc4sm4z574q-libgsf-1.14.42-dev/lib 
patching script interpreter paths in /nix/store/9vxz78rn0lv1kbl6hnmw8zc4sm4z574q-libgsf-1.14.42-dev
checking for references to /tmp/nix-build-libgsf-1.14.42.drv-0 in /nix/store/9vxz78rn0lv1kbl6hnmw8zc4sm4z574q-libgsf-1.14.42-dev...
```
