From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP emby: 3.5.2.0 -> 3.5.3.0 and migration from mono to dotnet
Date: Thu, 04 Oct 2018 17:36:22 +0000
Message-ID: <47659.c427105966@nixpkgs.nixlore.dev>
In-Reply-To: <47659@nixpkgs.nixlore.dev>
References: <47659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47659#issuecomment-427105966
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47659&attempt_id=c21e9f7f-5f80-422b-bf35-bcdaa6317be7)

Attempted: emby

Partial log (click to expand)
```
no configure script, doing nothing
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3cvin3yxq3927md8c4vl961mpsk48ahf-emby-3.5.3.0
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3cvin3yxq3927md8c4vl961mpsk48ahf-emby-3.5.3.0/bin
patching script interpreter paths in /nix/store/3cvin3yxq3927md8c4vl961mpsk48ahf-emby-3.5.3.0
checking for references to /build in /nix/store/3cvin3yxq3927md8c4vl961mpsk48ahf-emby-3.5.3.0...
/nix/store/3cvin3yxq3927md8c4vl961mpsk48ahf-emby-3.5.3.0
```
