From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torque: fix build with gcc7
Date: Sun, 11 Mar 2018 18:12:43 +0000
Message-ID: <36820.c372136072@nixpkgs.nixlore.dev>
In-Reply-To: <36820@nixpkgs.nixlore.dev>
References: <36820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36820#issuecomment-372136072
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36820&attempt_id=a2461e1b-946c-4e9e-977f-406edac8db95)

Attempted: torque

Partial log (click to expand)
```
shrinking /nix/store/08439yn03qx96phirvkrn89w0n3w1f75-torque-4.2.10/bin/trqauthd
gzipping man pages under /nix/store/08439yn03qx96phirvkrn89w0n3w1f75-torque-4.2.10/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/08439yn03qx96phirvkrn89w0n3w1f75-torque-4.2.10/lib  /nix/store/08439yn03qx96phirvkrn89w0n3w1f75-torque-4.2.10/bin
patching script interpreter paths in /nix/store/08439yn03qx96phirvkrn89w0n3w1f75-torque-4.2.10
/nix/store/08439yn03qx96phirvkrn89w0n3w1f75-torque-4.2.10/bin/nqs2pbs: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/08439yn03qx96phirvkrn89w0n3w1f75-torque-4.2.10/bin/pbs-config: interpreter directive changed from " /bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/08439yn03qx96phirvkrn89w0n3w1f75-torque-4.2.10/bin/pbs_mkdirs: interpreter directive changed from "/bin/sh                                     " to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/08439yn03qx96phirvkrn89w0n3w1f75-torque-4.2.10/bin/torque.setup: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/08439yn03qx96phirvkrn89w0n3w1f75-torque-4.2.10...
```
