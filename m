From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keynav: 0.20150730.0 -> 0.20180821.0
Date: Sun, 25 Nov 2018 15:18:42 +0000
Message-ID: <51024.c441447943@nixpkgs.nixlore.dev>
In-Reply-To: <51024@nixpkgs.nixlore.dev>
References: <51024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51024#issuecomment-441447943
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51024&attempt_id=e48c3cd3-faac-40a1-b08d-ebd5e0d99c9f)

Attempted: keynav

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4nnhz207dcpp46rzf2yv44mci3m47a1x-keynav-0.20180821.0
shrinking /nix/store/4nnhz207dcpp46rzf2yv44mci3m47a1x-keynav-0.20180821.0/bin/keynav
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4nnhz207dcpp46rzf2yv44mci3m47a1x-keynav-0.20180821.0/bin
patching script interpreter paths in /nix/store/4nnhz207dcpp46rzf2yv44mci3m47a1x-keynav-0.20180821.0
checking for references to /build in /nix/store/4nnhz207dcpp46rzf2yv44mci3m47a1x-keynav-0.20180821.0...
/nix/store/4nnhz207dcpp46rzf2yv44mci3m47a1x-keynav-0.20180821.0
```
