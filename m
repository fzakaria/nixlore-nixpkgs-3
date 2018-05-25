From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.28.3 -> 1.28.4
Date: Fri, 25 May 2018 02:19:09 +0000
Message-ID: <41067.c391921382@nixpkgs.nixlore.dev>
In-Reply-To: <41067@nixpkgs.nixlore.dev>
References: <41067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41067#issuecomment-391921382
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41067&attempt_id=37f11643-9515-4bd5-b77a-9e29d462edd5)

Attempted: busybox

Partial log (click to expand)
```

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zg6xlvd5vkzs23bxra39hkjbb6wx3ilg-busybox-1.28.4
shrinking /nix/store/zg6xlvd5vkzs23bxra39hkjbb6wx3ilg-busybox-1.28.4/bin/busybox
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zg6xlvd5vkzs23bxra39hkjbb6wx3ilg-busybox-1.28.4/bin  /nix/store/zg6xlvd5vkzs23bxra39hkjbb6wx3ilg-busybox-1.28.4/sbin
patching script interpreter paths in /nix/store/zg6xlvd5vkzs23bxra39hkjbb6wx3ilg-busybox-1.28.4
checking for references to /build in /nix/store/zg6xlvd5vkzs23bxra39hkjbb6wx3ilg-busybox-1.28.4...
moving /nix/store/zg6xlvd5vkzs23bxra39hkjbb6wx3ilg-busybox-1.28.4/sbin/* to /nix/store/zg6xlvd5vkzs23bxra39hkjbb6wx3ilg-busybox-1.28.4/bin
/nix/store/zg6xlvd5vkzs23bxra39hkjbb6wx3ilg-busybox-1.28.4
```
