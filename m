From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsaTools: 1.1.5 -> 1.1.6
Date: Wed, 11 Apr 2018 09:13:05 +0000
Message-ID: <38742.c380383935@nixpkgs.nixlore.dev>
In-Reply-To: <38742@nixpkgs.nixlore.dev>
References: <38742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38742#issuecomment-380383935
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38742&attempt_id=2db4783a-b09f-4447-8b15-308d13b0bbeb)

Attempted: alsaTools

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/q75mhvsznhn1jcbzwdimwfbdf1b23ibc-alsa-tools-1.1.6/lib  /nix/store/q75mhvsznhn1jcbzwdimwfbdf1b23ibc-alsa-tools-1.1.6/bin  /nix/store/q75mhvsznhn1jcbzwdimwfbdf1b23ibc-alsa-tools-1.1.6/sbin
patching script interpreter paths in /nix/store/q75mhvsznhn1jcbzwdimwfbdf1b23ibc-alsa-tools-1.1.6
/nix/store/q75mhvsznhn1jcbzwdimwfbdf1b23ibc-alsa-tools-1.1.6/sbin/ld10k1d: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/q75mhvsznhn1jcbzwdimwfbdf1b23ibc-alsa-tools-1.1.6/bin/init_live: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/q75mhvsznhn1jcbzwdimwfbdf1b23ibc-alsa-tools-1.1.6/bin/init_audigy_eq10: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/q75mhvsznhn1jcbzwdimwfbdf1b23ibc-alsa-tools-1.1.6/bin/init_audigy: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/q75mhvsznhn1jcbzwdimwfbdf1b23ibc-alsa-tools-1.1.6...
moving /nix/store/q75mhvsznhn1jcbzwdimwfbdf1b23ibc-alsa-tools-1.1.6/sbin/* to /nix/store/q75mhvsznhn1jcbzwdimwfbdf1b23ibc-alsa-tools-1.1.6/bin
/nix/store/q75mhvsznhn1jcbzwdimwfbdf1b23ibc-alsa-tools-1.1.6
```
