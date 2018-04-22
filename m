From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asterisk: 14.6.1 -> 15.3.0, 13.17.1 -> 13.20.0
Date: Sun, 22 Apr 2018 02:10:56 +0000
Message-ID: <38889.c383348935@nixpkgs.nixlore.dev>
In-Reply-To: <38889@nixpkgs.nixlore.dev>
References: <38889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38889#issuecomment-383348935
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38889&attempt_id=87cb3d66-79ec-4237-98c0-7682aea9165b)

Attempted: asterisk

Partial log (click to expand)
```
/nix/store/621rnj2lf4f8sb9rbkicg2chjp6aczaa-asterisk-15.3.0/var/lib/asterisk/scripts/ast_coredumper: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/621rnj2lf4f8sb9rbkicg2chjp6aczaa-asterisk-15.3.0/var/lib/asterisk/scripts/ast_loggrabber: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/621rnj2lf4f8sb9rbkicg2chjp6aczaa-asterisk-15.3.0/var/lib/asterisk/scripts/ast_logescalator: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/621rnj2lf4f8sb9rbkicg2chjp6aczaa-asterisk-15.3.0/sbin/safe_asterisk: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/621rnj2lf4f8sb9rbkicg2chjp6aczaa-asterisk-15.3.0/sbin/autosupport: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/621rnj2lf4f8sb9rbkicg2chjp6aczaa-asterisk-15.3.0/sbin/astgenkey: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/621rnj2lf4f8sb9rbkicg2chjp6aczaa-asterisk-15.3.0/sbin/astversion: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/621rnj2lf4f8sb9rbkicg2chjp6aczaa-asterisk-15.3.0...
moving /nix/store/621rnj2lf4f8sb9rbkicg2chjp6aczaa-asterisk-15.3.0/sbin/* to /nix/store/621rnj2lf4f8sb9rbkicg2chjp6aczaa-asterisk-15.3.0/bin
/nix/store/621rnj2lf4f8sb9rbkicg2chjp6aczaa-asterisk-15.3.0
```
