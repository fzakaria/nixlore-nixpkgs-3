From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: 0.2.0 -> 0.2.1
Date: Thu, 11 Oct 2018 10:16:08 +0000
Message-ID: <48203.c428901217@nixpkgs.nixlore.dev>
In-Reply-To: <48203@nixpkgs.nixlore.dev>
References: <48203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48203#issuecomment-428901217
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48203&attempt_id=d9bbf069-e8ba-4bcf-8f2e-87d3c4ef6882)

Attempted: alacritty

Partial log (click to expand)
```
post-installation fixup
gzipping man pages under /nix/store/v6kz4x24sqb4lrifch8l7y6ymzjzfxgl-alacritty-unstable-0.2.1/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v6kz4x24sqb4lrifch8l7y6ymzjzfxgl-alacritty-unstable-0.2.1/bin
patching script interpreter paths in /nix/store/v6kz4x24sqb4lrifch8l7y6ymzjzfxgl-alacritty-unstable-0.2.1
checking for references to /build in /nix/store/v6kz4x24sqb4lrifch8l7y6ymzjzfxgl-alacritty-unstable-0.2.1...
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/72f3ii0xlvx25aszpw1cks6iw9jankf4-alacritty-unstable-0.2.1-terminfo
checking for references to /build in /nix/store/72f3ii0xlvx25aszpw1cks6iw9jankf4-alacritty-unstable-0.2.1-terminfo...
/nix/store/v6kz4x24sqb4lrifch8l7y6ymzjzfxgl-alacritty-unstable-0.2.1
```
