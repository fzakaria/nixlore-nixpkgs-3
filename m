From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infiniband-diags: init at 2.0.0
Date: Fri, 02 Mar 2018 09:01:57 +0000
Message-ID: <36152.c369862122@nixpkgs.nixlore.dev>
In-Reply-To: <36152@nixpkgs.nixlore.dev>
References: <36152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36152#issuecomment-369862122
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36152&attempt_id=871a729c-c6d8-48ad-aaff-fb132096e408)

Partial log (click to expand)
```
/nix/store/9sa5ps2z3x1jjkc2b241k223apgg93xh-infiniband-diags-2.0.0/bin/ibhosts: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/9sa5ps2z3x1jjkc2b241k223apgg93xh-infiniband-diags-2.0.0/bin/ibfindnodesusing.pl: interpreter directive changed from "/usr/bin/perl" to "/nix/store/s029gmjpgvm776wfb56naqny9qja9339-perl-5.24.3/bin/perl"
/nix/store/9sa5ps2z3x1jjkc2b241k223apgg93xh-infiniband-diags-2.0.0/bin/ibrouters: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/9sa5ps2z3x1jjkc2b241k223apgg93xh-infiniband-diags-2.0.0/bin/ibidsverify.pl: interpreter directive changed from "/usr/bin/perl" to "/nix/store/s029gmjpgvm776wfb56naqny9qja9339-perl-5.24.3/bin/perl"
/nix/store/9sa5ps2z3x1jjkc2b241k223apgg93xh-infiniband-diags-2.0.0/bin/ibstatus: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/9sa5ps2z3x1jjkc2b241k223apgg93xh-infiniband-diags-2.0.0/bin/ibswitches: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-infiniband-diags-2.0.0.drv-0 in /nix/store/9sa5ps2z3x1jjkc2b241k223apgg93xh-infiniband-diags-2.0.0...
wrapping /nix/store/9sa5ps2z3x1jjkc2b241k223apgg93xh-infiniband-diags-2.0.0/bin/ibfindnodesusing.pl
wrapping /nix/store/9sa5ps2z3x1jjkc2b241k223apgg93xh-infiniband-diags-2.0.0/bin/ibidsverify.pl
/nix/store/9sa5ps2z3x1jjkc2b241k223apgg93xh-infiniband-diags-2.0.0
```
