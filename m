From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.10.4 -> 1.10.5
Date: Sun, 24 Jun 2018 06:20:43 +0000
Message-ID: <42498.c399732796@nixpkgs.nixlore.dev>
In-Reply-To: <42498@nixpkgs.nixlore.dev>
References: <42498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42498#issuecomment-399732796
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42498&attempt_id=b223dd50-da95-4a10-b972-9c128ba61a9d)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/f0xvvbmzqvginr9g1mrldz0s5x5hd0my-kubernetes-1.10.5-man
checking for references to /build in /nix/store/f0xvvbmzqvginr9g1mrldz0s5x5hd0my-kubernetes-1.10.5-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/i5ss7rv9ww8j4j40xjjhp6k1bk4ik9yr-kubernetes-1.10.5-pause
shrinking /nix/store/i5ss7rv9ww8j4j40xjjhp6k1bk4ik9yr-kubernetes-1.10.5-pause/bin/pause
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i5ss7rv9ww8j4j40xjjhp6k1bk4ik9yr-kubernetes-1.10.5-pause/bin
patching script interpreter paths in /nix/store/i5ss7rv9ww8j4j40xjjhp6k1bk4ik9yr-kubernetes-1.10.5-pause
checking for references to /build in /nix/store/i5ss7rv9ww8j4j40xjjhp6k1bk4ik9yr-kubernetes-1.10.5-pause...
/nix/store/wvgp2pcmxsvzxvbl0a4w0qmwgkw2nifq-kubernetes-1.10.5
```
