From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update: easyjson, hydron, meguca, nodePackages: meguca; Improve: quicktemplate
Date: Wed, 25 Jul 2018 18:20:37 +0000
Message-ID: <43792.c407848983@nixpkgs.nixlore.dev>
In-Reply-To: <43792@nixpkgs.nixlore.dev>
References: <43792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43792#issuecomment-407848983
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43792&attempt_id=be91be59-8808-46ad-8cee-e0874b887ce0)

Attempted: easyjson, hydron, quicktemplate

The following builds were skipped because they don't evaluate on aarch64-linux: meguca

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/gilf9ghi57mqpsfr5vb3km4fs8583876-hydron-unstable-2018-07-25-bin
shrinking /nix/store/gilf9ghi57mqpsfr5vb3km4fs8583876-hydron-unstable-2018-07-25-bin/bin/hydron
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gilf9ghi57mqpsfr5vb3km4fs8583876-hydron-unstable-2018-07-25-bin/bin
patching script interpreter paths in /nix/store/gilf9ghi57mqpsfr5vb3km4fs8583876-hydron-unstable-2018-07-25-bin
checking for references to /build in /nix/store/gilf9ghi57mqpsfr5vb3km4fs8583876-hydron-unstable-2018-07-25-bin...
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
/nix/store/mirjvcikrwm3d9f06yrwk75vyhs97ma4-easyjson-unstable-2018-07-24-bin
/nix/store/gilf9ghi57mqpsfr5vb3km4fs8583876-hydron-unstable-2018-07-25-bin
/nix/store/5f08bdwf2bnzw6w38hzsk45p9fllam11-quicktemplate-unstable-2018-04-30-bin
```
