From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matterbridge: 1.7.1 -> 1.11.0
Date: Mon, 06 Aug 2018 11:06:01 +0000
Message-ID: <44547.c410672507@nixpkgs.nixlore.dev>
In-Reply-To: <44547@nixpkgs.nixlore.dev>
References: <44547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44547#issuecomment-410672507
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44547&attempt_id=3e91cd14-7dd4-4c38-a8ea-9fa15ee72796)

Attempted: matterbridge

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rgiv19fpamcrvbn511rrm7s5y9hq6k30-matterbridge-1.11.0-bin
shrinking /nix/store/rgiv19fpamcrvbn511rrm7s5y9hq6k30-matterbridge-1.11.0-bin/bin/matterbridge
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rgiv19fpamcrvbn511rrm7s5y9hq6k30-matterbridge-1.11.0-bin/bin 
patching script interpreter paths in /nix/store/rgiv19fpamcrvbn511rrm7s5y9hq6k30-matterbridge-1.11.0-bin
checking for references to /tmp/nix-build-matterbridge-1.11.0.drv-0 in /nix/store/rgiv19fpamcrvbn511rrm7s5y9hq6k30-matterbridge-1.11.0-bin...
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
/nix/store/rgiv19fpamcrvbn511rrm7s5y9hq6k30-matterbridge-1.11.0-bin
```
