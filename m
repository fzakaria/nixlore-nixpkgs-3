From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] kubernetes: 1.9.1 -> 1.9.8
Date: Sun, 24 Jun 2018 10:28:35 +0000
Message-ID: <42520.c399745939@nixpkgs.nixlore.dev>
In-Reply-To: <42520@nixpkgs.nixlore.dev>
References: <42520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42520#issuecomment-399745939
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42520&attempt_id=b1bddbb6-c901-4287-a7c6-ee26577253fc)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/0zmifxr2ki3lcq747n0m4anf5ghxwvnp-kubernetes-1.9.8-man
checking for references to /build in /nix/store/0zmifxr2ki3lcq747n0m4anf5ghxwvnp-kubernetes-1.9.8-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/cwizg6x544mw9xgg6j7i7lcsbgs88qyd-kubernetes-1.9.8-pause
shrinking /nix/store/cwizg6x544mw9xgg6j7i7lcsbgs88qyd-kubernetes-1.9.8-pause/bin/pause
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cwizg6x544mw9xgg6j7i7lcsbgs88qyd-kubernetes-1.9.8-pause/bin
patching script interpreter paths in /nix/store/cwizg6x544mw9xgg6j7i7lcsbgs88qyd-kubernetes-1.9.8-pause
checking for references to /build in /nix/store/cwizg6x544mw9xgg6j7i7lcsbgs88qyd-kubernetes-1.9.8-pause...
/nix/store/rvkjx5ajagxh5xf0qqfmjizj3kz2lxr8-kubernetes-1.9.8
```
