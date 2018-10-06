From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shorewall: init at 5.2.3.3
Date: Sat, 06 Oct 2018 03:51:34 +0000
Message-ID: <46131.c427543289@nixpkgs.nixlore.dev>
In-Reply-To: <46131@nixpkgs.nixlore.dev>
References: <46131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46131#issuecomment-427543289
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46131&attempt_id=81fad577-550c-4e96-8b04-50dc32fe45f7)

Attempted: shorewall

Partial log (click to expand)
```
unpacking source archive /nix/store/5ra5hgwjrc9cf0msy2myd5l3gb9ccpma-shorewall-core-5.2.0.5.tar.bz2
source root is shorewall-core-5.2.0.5
setting SOURCE_DATE_EPOCH to timestamp 1533490384 of file shorewall-core-5.2.0.5/manpages/shorewall.xml
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
/nix/store/fih47c6k33lkf0hblsfg1dyp05kw22xa-stdenv-linux/setup: ./configure: /bin/bash: bad interpreter: No such file or directory
builder for '/nix/store/naqmg597rhxymn0digf86pb9sbiik0k1-shorewall-core-5.2.0.5.drv' failed with exit code 126
cannot build derivation '/nix/store/jflsbpqcmvjvz019yccyac8izmi8gl5n-shorewall-5.2.0.5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/jflsbpqcmvjvz019yccyac8izmi8gl5n-shorewall-5.2.0.5.drv' failed
```
