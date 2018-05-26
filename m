From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcelog: 157 -> 158
Date: Sat, 26 May 2018 20:33:54 +0000
Message-ID: <41112.c392286508@nixpkgs.nixlore.dev>
In-Reply-To: <41112@nixpkgs.nixlore.dev>
References: <41112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41112#issuecomment-392286508
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41112&attempt_id=f8a55046-bf00-4ea1-817a-6daeb0bd21e2)

Attempted: mcelog

Partial log (click to expand)
```
/nix/store/xdsm74bfgmgb6sfbgyf5jhvc1s2i6qrb-mcelog-158/etc/mcelog/unknown-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/xdsm74bfgmgb6sfbgyf5jhvc1s2i6qrb-mcelog-158/etc/mcelog/iomca-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/xdsm74bfgmgb6sfbgyf5jhvc1s2i6qrb-mcelog-158/etc/mcelog/bus-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/xdsm74bfgmgb6sfbgyf5jhvc1s2i6qrb-mcelog-158/etc/mcelog/socket-memory-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/xdsm74bfgmgb6sfbgyf5jhvc1s2i6qrb-mcelog-158/etc/mcelog/page-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/xdsm74bfgmgb6sfbgyf5jhvc1s2i6qrb-mcelog-158/etc/mcelog/dimm-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/xdsm74bfgmgb6sfbgyf5jhvc1s2i6qrb-mcelog-158/etc/mcelog/cache-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/xdsm74bfgmgb6sfbgyf5jhvc1s2i6qrb-mcelog-158...
moving /nix/store/xdsm74bfgmgb6sfbgyf5jhvc1s2i6qrb-mcelog-158/sbin/* to /nix/store/xdsm74bfgmgb6sfbgyf5jhvc1s2i6qrb-mcelog-158/bin
/nix/store/xdsm74bfgmgb6sfbgyf5jhvc1s2i6qrb-mcelog-158
```
