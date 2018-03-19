From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hologram: 20170130 -> 20180319
Date: Mon, 19 Mar 2018 22:35:02 +0000
Message-ID: <37393.c374407192@nixpkgs.nixlore.dev>
In-Reply-To: <37393@nixpkgs.nixlore.dev>
References: <37393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37393#issuecomment-374407192
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37393&attempt_id=349d7135-4b0e-496c-a676-4b1f6ff2a782)

Attempted: hologram

Partial log (click to expand)
```
/nix/store/4jln98aqiglx6p5975jd35kyfpzi70s4-hologram-20180319-a7bab58/share/go/src/github.com/AdRoll/hologram/buildscripts/build_osx_pkgs.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/4jln98aqiglx6p5975jd35kyfpzi70s4-hologram-20180319-a7bab58/share/go/src/github.com/AdRoll/hologram/buildscripts/build_linux_pkgs.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/4jln98aqiglx6p5975jd35kyfpzi70s4-hologram-20180319-a7bab58/share/go/src/github.com/AdRoll/hologram/docker/server/start.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/4jln98aqiglx6p5975jd35kyfpzi70s4-hologram-20180319-a7bab58/share/go/src/github.com/AdRoll/hologram/docker/server/build-container.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/4jln98aqiglx6p5975jd35kyfpzi70s4-hologram-20180319-a7bab58/share/go/src/github.com/AdRoll/hologram/hologram.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/4jln98aqiglx6p5975jd35kyfpzi70s4-hologram-20180319-a7bab58/share/go/src/github.com/AdRoll/hologram/vendor/github.com/peterbourgon/g2s/fix.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/4jln98aqiglx6p5975jd35kyfpzi70s4-hologram-20180319-a7bab58/share/go/src/github.com/AdRoll/hologram/agent/support/darwin/postinstall.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/4jln98aqiglx6p5975jd35kyfpzi70s4-hologram-20180319-a7bab58/share/go/src/github.com/AdRoll/hologram/agent/support/darwin/preinstall.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/4jln98aqiglx6p5975jd35kyfpzi70s4-hologram-20180319-a7bab58...
/nix/store/q3srvdn1sc1j29qlncp5brg3w3a31xdc-hologram-20180319-a7bab58-bin
```
