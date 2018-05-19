From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] connman: 1.35 -> 1.36
Date: Sat, 19 May 2018 15:40:59 +0000
Message-ID: <40775.c390413172@nixpkgs.nixlore.dev>
In-Reply-To: <40775@nixpkgs.nixlore.dev>
References: <40775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40775#issuecomment-390413172
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40775&attempt_id=650e7120-0f44-42ff-8eda-53566bf0caab)

Attempted: connman

Partial log (click to expand)
```
shrinking /nix/store/af83ji4wljdwf0gl4vqkn3d0s858s4lj-connman-1.36/sbin/connmand-wait-online
shrinking /nix/store/af83ji4wljdwf0gl4vqkn3d0s858s4lj-connman-1.36/sbin/connmand
shrinking /nix/store/af83ji4wljdwf0gl4vqkn3d0s858s4lj-connman-1.36/bin/connmanctl
gzipping man pages under /nix/store/af83ji4wljdwf0gl4vqkn3d0s858s4lj-connman-1.36/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/af83ji4wljdwf0gl4vqkn3d0s858s4lj-connman-1.36/lib  /nix/store/af83ji4wljdwf0gl4vqkn3d0s858s4lj-connman-1.36/bin  /nix/store/af83ji4wljdwf0gl4vqkn3d0s858s4lj-connman-1.36/sbin
patching script interpreter paths in /nix/store/af83ji4wljdwf0gl4vqkn3d0s858s4lj-connman-1.36
checking for references to /build in /nix/store/af83ji4wljdwf0gl4vqkn3d0s858s4lj-connman-1.36...
moving /nix/store/af83ji4wljdwf0gl4vqkn3d0s858s4lj-connman-1.36/sbin/* to /nix/store/af83ji4wljdwf0gl4vqkn3d0s858s4lj-connman-1.36/bin
/nix/store/af83ji4wljdwf0gl4vqkn3d0s858s4lj-connman-1.36
```
