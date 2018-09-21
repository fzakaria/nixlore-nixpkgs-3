From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burp: 2.1.32 -> 2.2.4
Date: Fri, 21 Sep 2018 01:20:40 +0000
Message-ID: <47093.c423383614@nixpkgs.nixlore.dev>
In-Reply-To: <47093@nixpkgs.nixlore.dev>
References: <47093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47093#issuecomment-423383614
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47093&attempt_id=dab496ba-2c8e-4b85-9433-31af95a01640)

Attempted: burp

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/dg5mzh1zl0s8nb4x4psaxr17d5rz9qgr-burp-2.2.4
/nix/store/dg5mzh1zl0s8nb4x4psaxr17d5rz9qgr-burp-2.2.4/share/burp/scripts/notify_script: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/dg5mzh1zl0s8nb4x4psaxr17d5rz9qgr-burp-2.2.4/share/burp/scripts/summary_script: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/dg5mzh1zl0s8nb4x4psaxr17d5rz9qgr-burp-2.2.4/share/burp/scripts/ssl_extra_checks_script: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/dg5mzh1zl0s8nb4x4psaxr17d5rz9qgr-burp-2.2.4/share/burp/scripts/timer_script: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/dg5mzh1zl0s8nb4x4psaxr17d5rz9qgr-burp-2.2.4/share/burp/scripts/backup_tool_script: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/dg5mzh1zl0s8nb4x4psaxr17d5rz9qgr-burp-2.2.4/sbin/burp_ca: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/dg5mzh1zl0s8nb4x4psaxr17d5rz9qgr-burp-2.2.4...
moving /nix/store/dg5mzh1zl0s8nb4x4psaxr17d5rz9qgr-burp-2.2.4/sbin/* to /nix/store/dg5mzh1zl0s8nb4x4psaxr17d5rz9qgr-burp-2.2.4/bin
/nix/store/dg5mzh1zl0s8nb4x4psaxr17d5rz9qgr-burp-2.2.4
```
