From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadowfox-updater: init at 1.5.2
Date: Wed, 27 Jun 2018 21:53:42 +0000
Message-ID: <42313.c400841257@nixpkgs.nixlore.dev>
In-Reply-To: <42313@nixpkgs.nixlore.dev>
References: <42313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42313#issuecomment-400841257
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42313&attempt_id=529cfd77-3870-4c84-b6e8-85e020f9c814)

Attempted: shadowfox

Partial log (click to expand)
```
shrinking /nix/store/ffwl7w9vk3jwdpzhkqc1lg6hfa2h5h8a-shadowfox-1.5.2-bin/bin/shadowfox-updater
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ffwl7w9vk3jwdpzhkqc1lg6hfa2h5h8a-shadowfox-1.5.2-bin/bin
patching script interpreter paths in /nix/store/ffwl7w9vk3jwdpzhkqc1lg6hfa2h5h8a-shadowfox-1.5.2-bin
checking for references to /build in /nix/store/ffwl7w9vk3jwdpzhkqc1lg6hfa2h5h8a-shadowfox-1.5.2-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/zi827z26ikivqycbsv8g5dkbns32p20r-shadowfox-1.5.2
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/zi827z26ikivqycbsv8g5dkbns32p20r-shadowfox-1.5.2
checking for references to /build in /nix/store/zi827z26ikivqycbsv8g5dkbns32p20r-shadowfox-1.5.2...
/nix/store/ffwl7w9vk3jwdpzhkqc1lg6hfa2h5h8a-shadowfox-1.5.2-bin
```
