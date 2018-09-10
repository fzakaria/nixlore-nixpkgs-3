From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] govendor: init at 1.0.9
Date: Mon, 10 Sep 2018 14:42:15 +0000
Message-ID: <46485.c419938181@nixpkgs.nixlore.dev>
In-Reply-To: <46485@nixpkgs.nixlore.dev>
References: <46485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46485#issuecomment-419938181
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46485&attempt_id=4ca4a353-b613-4eea-91e5-d20d8bdede58)

Attempted: govendor

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3zwhn8c15h9v35afgbi8f2fizya2a00z-govendor-1.0.9-bin
shrinking /nix/store/3zwhn8c15h9v35afgbi8f2fizya2a00z-govendor-1.0.9-bin/bin/govendor
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3zwhn8c15h9v35afgbi8f2fizya2a00z-govendor-1.0.9-bin/bin
patching script interpreter paths in /nix/store/3zwhn8c15h9v35afgbi8f2fizya2a00z-govendor-1.0.9-bin
checking for references to /build in /nix/store/3zwhn8c15h9v35afgbi8f2fizya2a00z-govendor-1.0.9-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/3zwhn8c15h9v35afgbi8f2fizya2a00z-govendor-1.0.9-bin
```
