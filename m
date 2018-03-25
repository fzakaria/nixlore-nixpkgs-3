From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debian-devscripts: add dpkg to PATH
Date: Sun, 25 Mar 2018 09:21:03 +0000
Message-ID: <37755.c375956531@nixpkgs.nixlore.dev>
In-Reply-To: <37755@nixpkgs.nixlore.dev>
References: <37755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37755#issuecomment-375956531
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37755&attempt_id=1b512a47-d10a-4007-bfb0-c201f89b4c3d)

Attempted: debian-devscripts

Partial log (click to expand)
```
/nix/store/fjmz3xj2l31vjm21jflqilibwiiy2j14-debian-devscripts-2.16.8/bin/.dcontrol-wrapped: interpreter directive changed from "/usr/bin/perl" to "/nix/store/icf1qhlpnbq1gag3x0dp2qsa0kkfvgan-perl-5.24.3/bin/perl"
/nix/store/fjmz3xj2l31vjm21jflqilibwiiy2j14-debian-devscripts-2.16.8/bin/.dcmd-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/fjmz3xj2l31vjm21jflqilibwiiy2j14-debian-devscripts-2.16.8/bin/.cvs-debuild-wrapped: interpreter directive changed from "/usr/bin/perl" to "/nix/store/icf1qhlpnbq1gag3x0dp2qsa0kkfvgan-perl-5.24.3/bin/perl"
/nix/store/fjmz3xj2l31vjm21jflqilibwiiy2j14-debian-devscripts-2.16.8/bin/.checkbashisms-wrapped: interpreter directive changed from "/usr/bin/perl" to "/nix/store/icf1qhlpnbq1gag3x0dp2qsa0kkfvgan-perl-5.24.3/bin/perl"
/nix/store/fjmz3xj2l31vjm21jflqilibwiiy2j14-debian-devscripts-2.16.8/bin/.chdist-wrapped: interpreter directive changed from "/usr/bin/perl" to "/nix/store/icf1qhlpnbq1gag3x0dp2qsa0kkfvgan-perl-5.24.3/bin/perl"
/nix/store/fjmz3xj2l31vjm21jflqilibwiiy2j14-debian-devscripts-2.16.8/bin/.build-rdeps-wrapped: interpreter directive changed from "/usr/bin/perl" to "/nix/store/icf1qhlpnbq1gag3x0dp2qsa0kkfvgan-perl-5.24.3/bin/perl"
/nix/store/fjmz3xj2l31vjm21jflqilibwiiy2j14-debian-devscripts-2.16.8/bin/.bts-wrapped: interpreter directive changed from "/usr/bin/perl" to "/nix/store/icf1qhlpnbq1gag3x0dp2qsa0kkfvgan-perl-5.24.3/bin/perl"
/nix/store/fjmz3xj2l31vjm21jflqilibwiiy2j14-debian-devscripts-2.16.8/bin/.add-patch-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/fjmz3xj2l31vjm21jflqilibwiiy2j14-debian-devscripts-2.16.8...
/nix/store/fjmz3xj2l31vjm21jflqilibwiiy2j14-debian-devscripts-2.16.8
```
