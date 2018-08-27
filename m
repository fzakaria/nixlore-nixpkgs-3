From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mandoc: 1.13.4 -> 1.14.4
Date: Mon, 27 Aug 2018 07:06:38 +0000
Message-ID: <45642.c416134833@nixpkgs.nixlore.dev>
In-Reply-To: <45642@nixpkgs.nixlore.dev>
References: <45642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45642#issuecomment-416134833
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45642&attempt_id=82e8205a-44ac-4621-a38a-d917e9cb5c38)

Attempted: mandoc

Partial log (click to expand)
```
source root is mandoc-1.14.4
setting SOURCE_DATE_EPOCH to timestamp 1533739911 of file mandoc-1.14.4/tree.c
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
configure flags: --prefix=/nix/store/mdzrs7i3srzbv7v1m4yzbx7nmdfs009x-mandoc-1.14.4
file config.log: writing...
env: 'make': No such file or directory
builder for '/nix/store/4kwm8hi70kfj9hrfjrqdm58vc6c2iidb-mandoc-1.14.4.drv' failed with exit code 127
error: build of '/nix/store/4kwm8hi70kfj9hrfjrqdm58vc6c2iidb-mandoc-1.14.4.drv' failed
```
