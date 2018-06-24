From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpodder: 3.10.2 -> 3.10.3
Date: Sun, 24 Jun 2018 09:48:44 +0000
Message-ID: <42508.c399743699@nixpkgs.nixlore.dev>
In-Reply-To: <42508@nixpkgs.nixlore.dev>
References: <42508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42508#issuecomment-399743699
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42508&attempt_id=ec0e2b3e-67fe-4917-a3f7-d746ca6323c2)

Attempted: gpodder

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/bgv17kvs6457qg956l793hgm0r0lxg49-python3.6-dbus-python-1.2.4/lib
patching script interpreter paths in /nix/store/bgv17kvs6457qg956l793hgm0r0lxg49-python3.6-dbus-python-1.2.4
running install tests
installcheck flags: SHELL=/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash installcheck
make: Nothing to be done for 'installcheck'.
cannot build derivation '/nix/store/h7kmj3pfcwzvrazc0hrj9da2dfsnykxq-gpodder-3.10.3.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/h7kmj3pfcwzvrazc0hrj9da2dfsnykxq-gpodder-3.10.3.drv' failed
```
