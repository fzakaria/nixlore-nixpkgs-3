From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythia: 8.219 -> 8.226
Date: Wed, 28 Feb 2018 03:32:14 +0000
Message-ID: <35980.c369110141@nixpkgs.nixlore.dev>
In-Reply-To: <35980@nixpkgs.nixlore.dev>
References: <35980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35980#issuecomment-369110141
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35980&attempt_id=7c6982d2-5be4-494c-a865-622ff957d9fe)

Partial log (click to expand)
```
rsync -a examples /nix/store/whxh0pc4qfz97dhxsn8ya9pwy1w9msz1-pythia-8.226/share/Pythia8 --exclude .svn
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/whxh0pc4qfz97dhxsn8ya9pwy1w9msz1-pythia-8.226
shrinking /nix/store/whxh0pc4qfz97dhxsn8ya9pwy1w9msz1-pythia-8.226/lib/libpythia8.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/whxh0pc4qfz97dhxsn8ya9pwy1w9msz1-pythia-8.226/lib  /nix/store/whxh0pc4qfz97dhxsn8ya9pwy1w9msz1-pythia-8.226/bin 
patching script interpreter paths in /nix/store/whxh0pc4qfz97dhxsn8ya9pwy1w9msz1-pythia-8.226
/nix/store/whxh0pc4qfz97dhxsn8ya9pwy1w9msz1-pythia-8.226/bin/pythia8-config: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-pythia-8.226.drv-0 in /nix/store/whxh0pc4qfz97dhxsn8ya9pwy1w9msz1-pythia-8.226...
/nix/store/whxh0pc4qfz97dhxsn8ya9pwy1w9msz1-pythia-8.226
```
