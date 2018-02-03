From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmediathekview: init at 2017-04-16
Date: Sat, 03 Feb 2018 22:25:15 +0000
Message-ID: <34566.c362859806@nixpkgs.nixlore.dev>
In-Reply-To: <34566@nixpkgs.nixlore.dev>
References: <34566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34566#issuecomment-362859806
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34566&attempt_id=0345a30a-077c-4e7b-8622-63da41a0a0e0)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/7w7yabm1dkhjcp7m1vi6nx1qkiiw8ch7-QMediathekView-2017-04-16
shrinking /nix/store/7w7yabm1dkhjcp7m1vi6nx1qkiiw8ch7-QMediathekView-2017-04-16/bin/QMediathekView
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7w7yabm1dkhjcp7m1vi6nx1qkiiw8ch7-QMediathekView-2017-04-16/bin 
patching script interpreter paths in /nix/store/7w7yabm1dkhjcp7m1vi6nx1qkiiw8ch7-QMediathekView-2017-04-16
checking for references to /tmp/nix-build-QMediathekView-2017-04-16.drv-0 in /nix/store/7w7yabm1dkhjcp7m1vi6nx1qkiiw8ch7-QMediathekView-2017-04-16...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/7w7yabm1dkhjcp7m1vi6nx1qkiiw8ch7-QMediathekView-2017-04-16
```
