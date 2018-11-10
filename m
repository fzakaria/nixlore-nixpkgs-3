From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: 1.1.11 -> 2.0.1
Date: Sat, 10 Nov 2018 06:17:38 +0000
Message-ID: <50129.c437561857@nixpkgs.nixlore.dev>
In-Reply-To: <50129@nixpkgs.nixlore.dev>
References: <50129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50129#issuecomment-437561857
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50129&attempt_id=57fec16b-7f79-43e5-bfc0-937d5a3c6463)

Attempted: fluidsynth

Partial log (click to expand)
```
cannot build derivation '/nix/store/i029fiqz9v5d86bqgc414mp3nm92ypvk-apple-framework-QuartzCore.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/04h2sddwnfggxxdrh6a91hxsfqs1s63b-apple-framework-Carbon.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/5ra2sdicgwmh6mh2m131avsx5wygjfsv-apple-framework-AudioUnit.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/1108ha38z8mrhzkgbsz1k2zgc4012ipl-apple-framework-AudioToolbox.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/bksfica5xq0qvbvc5sgh1sxw4qaq6391-libvorbis-1.3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/n7cfzqln3aw0rdkhzfzhmb5whb310g0a-libsndfile-1.0.28.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/mxg7navm136fiirnrkwqcz3xdmmbvm83-libuv-1.23.2.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/afkbp8bilgk1zx5xpg2i11rwp236vdg5-cmake-3.12.1.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/rh7gmxp9w95m32y5hg0r0y37qr928cxq-fluidsynth-2.0.1.drv': 10 dependencies couldn't be built
error: build of '/nix/store/rh7gmxp9w95m32y5hg0r0y37qr928cxq-fluidsynth-2.0.1.drv' failed
```
