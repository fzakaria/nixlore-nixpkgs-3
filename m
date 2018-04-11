From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burp: 2.1.30 -> 2.1.32
Date: Wed, 11 Apr 2018 09:55:04 +0000
Message-ID: <38746.c380395891@nixpkgs.nixlore.dev>
In-Reply-To: <38746@nixpkgs.nixlore.dev>
References: <38746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38746#issuecomment-380395891
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38746&attempt_id=6d9bb478-3a67-4d4e-9a5b-63adff58e20b)

Attempted: burp

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/rzzzpbyxgbgnmjph7l0dfkxvh1hwkl72-burp-2.1.32/bin  /nix/store/rzzzpbyxgbgnmjph7l0dfkxvh1hwkl72-burp-2.1.32/sbin
patching script interpreter paths in /nix/store/rzzzpbyxgbgnmjph7l0dfkxvh1hwkl72-burp-2.1.32
/nix/store/rzzzpbyxgbgnmjph7l0dfkxvh1hwkl72-burp-2.1.32/share/burp/scripts/ssl_extra_checks_script: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/rzzzpbyxgbgnmjph7l0dfkxvh1hwkl72-burp-2.1.32/share/burp/scripts/notify_script: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/rzzzpbyxgbgnmjph7l0dfkxvh1hwkl72-burp-2.1.32/share/burp/scripts/timer_script: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/rzzzpbyxgbgnmjph7l0dfkxvh1hwkl72-burp-2.1.32/share/burp/scripts/summary_script: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/rzzzpbyxgbgnmjph7l0dfkxvh1hwkl72-burp-2.1.32/sbin/burp_ca: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/rzzzpbyxgbgnmjph7l0dfkxvh1hwkl72-burp-2.1.32...
moving /nix/store/rzzzpbyxgbgnmjph7l0dfkxvh1hwkl72-burp-2.1.32/sbin/* to /nix/store/rzzzpbyxgbgnmjph7l0dfkxvh1hwkl72-burp-2.1.32/bin
/nix/store/rzzzpbyxgbgnmjph7l0dfkxvh1hwkl72-burp-2.1.32
```
