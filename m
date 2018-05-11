From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerline-go: 1.10.0 -> 1.11.0
Date: Fri, 11 May 2018 18:37:55 +0000
Message-ID: <40369.c388450299@nixpkgs.nixlore.dev>
In-Reply-To: <40369@nixpkgs.nixlore.dev>
References: <40369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40369#issuecomment-388450299
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40369&attempt_id=3d0d04ca-2b88-4589-8df8-2b0ad73c3727)

Attempted: powerline-go

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/igbzdhk2xbhv1qg93yb3wahbgxx1g9rh-powerline-go-1.11.0-bin/bin
patching script interpreter paths in /nix/store/igbzdhk2xbhv1qg93yb3wahbgxx1g9rh-powerline-go-1.11.0-bin
checking for references to /build in /nix/store/igbzdhk2xbhv1qg93yb3wahbgxx1g9rh-powerline-go-1.11.0-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/6j28dpkrlim4fzdrp8i7w2wcm7679zr2-powerline-go-1.11.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/6j28dpkrlim4fzdrp8i7w2wcm7679zr2-powerline-go-1.11.0
/nix/store/6j28dpkrlim4fzdrp8i7w2wcm7679zr2-powerline-go-1.11.0/share/go/src/github.com/justjanne/powerline-go/generatePreview.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/6j28dpkrlim4fzdrp8i7w2wcm7679zr2-powerline-go-1.11.0...
/nix/store/igbzdhk2xbhv1qg93yb3wahbgxx1g9rh-powerline-go-1.11.0-bin
```
