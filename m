From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] libinput: 1.9.4 -> 1.10.0
Date: Tue, 27 Feb 2018 05:43:46 +0000
Message-ID: <35775.c368754565@nixpkgs.nixlore.dev>
In-Reply-To: <35775@nixpkgs.nixlore.dev>
References: <35775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35775#issuecomment-368754565
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35775&attempt_id=b09a38b5-8ab4-4e8a-8c29-53648c2ff1ad)

Partial log (click to expand)
```
/nix/store/zx5s9rsk3jh7n9vlx7824chzd54fw3nd-libinput-1.10.0/libexec/libinput/libinput-measure-trackpoint-range: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/p1bp0kpmxi7nzrla7n7c4waqic0a2myk-python3-3.6.4/bin/python3"
/nix/store/zx5s9rsk3jh7n9vlx7824chzd54fw3nd-libinput-1.10.0/libexec/libinput/libinput-measure-touchpad-tap: interpreter directive changed from "/usr/bin/python3" to "/nix/store/p1bp0kpmxi7nzrla7n7c4waqic0a2myk-python3-3.6.4/bin/python3"
/nix/store/zx5s9rsk3jh7n9vlx7824chzd54fw3nd-libinput-1.10.0/libexec/libinput/libinput-measure-touchpad-pressure: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/p1bp0kpmxi7nzrla7n7c4waqic0a2myk-python3-3.6.4/bin/python3"
checking for references to /tmp/nix-build-libinput-1.10.0.drv-0 in /nix/store/zx5s9rsk3jh7n9vlx7824chzd54fw3nd-libinput-1.10.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/763jqxjdgg150hh3kvvq5k15bkrzgbss-libinput-1.10.0-dev
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/763jqxjdgg150hh3kvvq5k15bkrzgbss-libinput-1.10.0-dev/lib 
patching script interpreter paths in /nix/store/763jqxjdgg150hh3kvvq5k15bkrzgbss-libinput-1.10.0-dev
checking for references to /tmp/nix-build-libinput-1.10.0.drv-0 in /nix/store/763jqxjdgg150hh3kvvq5k15bkrzgbss-libinput-1.10.0-dev...
/nix/store/zx5s9rsk3jh7n9vlx7824chzd54fw3nd-libinput-1.10.0
```
