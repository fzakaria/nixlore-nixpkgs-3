From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hologram: 20170130 -> 20180319
Date: Mon, 19 Mar 2018 22:35:31 +0000
Message-ID: <37393.c374407324@nixpkgs.nixlore.dev>
In-Reply-To: <37393@nixpkgs.nixlore.dev>
References: <37393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37393#issuecomment-374407324
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37393&attempt_id=a4cb5f2d-ddf5-4436-9df0-138f5efb3ba1)

Attempted: hologram

Partial log (click to expand)
```
/nix/store/phbhm4w5h7lgdfkqv254ndv6vvin9fdv-hologram-20180319-a7bab58/share/go/src/github.com/AdRoll/hologram/buildscripts/build_osx_pkgs.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/phbhm4w5h7lgdfkqv254ndv6vvin9fdv-hologram-20180319-a7bab58/share/go/src/github.com/AdRoll/hologram/buildscripts/compile_hologram.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/phbhm4w5h7lgdfkqv254ndv6vvin9fdv-hologram-20180319-a7bab58/share/go/src/github.com/AdRoll/hologram/buildscripts/generate_docs.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/phbhm4w5h7lgdfkqv254ndv6vvin9fdv-hologram-20180319-a7bab58/share/go/src/github.com/AdRoll/hologram/buildscripts/start.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/phbhm4w5h7lgdfkqv254ndv6vvin9fdv-hologram-20180319-a7bab58/share/go/src/github.com/AdRoll/hologram/docker/server/build-container.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/phbhm4w5h7lgdfkqv254ndv6vvin9fdv-hologram-20180319-a7bab58/share/go/src/github.com/AdRoll/hologram/docker/server/start.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/phbhm4w5h7lgdfkqv254ndv6vvin9fdv-hologram-20180319-a7bab58/share/go/src/github.com/AdRoll/hologram/hologram.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/phbhm4w5h7lgdfkqv254ndv6vvin9fdv-hologram-20180319-a7bab58/share/go/src/github.com/AdRoll/hologram/vendor/github.com/peterbourgon/g2s/fix.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/phbhm4w5h7lgdfkqv254ndv6vvin9fdv-hologram-20180319-a7bab58...
/nix/store/jw8hva5nwbak3j602h0kp9klpjzr6703-hologram-20180319-a7bab58-bin
```
