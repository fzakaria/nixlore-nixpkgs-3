From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dart: 1.24.3 -> 2.0.0
Date: Sun, 30 Sep 2018 20:49:46 +0000
Message-ID: <46533.c425750966@nixpkgs.nixlore.dev>
In-Reply-To: <46533@nixpkgs.nixlore.dev>
References: <46533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46533#issuecomment-425750966
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46533&attempt_id=fa8ef849-861c-4160-acf0-2b10369493e6)

Attempted: dart_stable, dart_old

Partial log (click to expand)
```
/nix/store/vfdx2dk1z2y76i2f6frwmmac9a6dg0sg-dart-2.0.0/bin/dartdevk: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/vfdx2dk1z2y76i2f6frwmmac9a6dg0sg-dart-2.0.0/bin/dartdevc: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/vfdx2dk1z2y76i2f6frwmmac9a6dg0sg-dart-2.0.0/bin/dartanalyzer: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/vfdx2dk1z2y76i2f6frwmmac9a6dg0sg-dart-2.0.0/bin/pub: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/vfdx2dk1z2y76i2f6frwmmac9a6dg0sg-dart-2.0.0/lib/analysis_server/tool/spec/generate_files: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/vfdx2dk1z2y76i2f6frwmmac9a6dg0sg-dart-2.0.0/lib/analyzer/tool/generate_files: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/vfdx2dk1z2y76i2f6frwmmac9a6dg0sg-dart-2.0.0/lib/front_end/tool/fasta: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/vfdx2dk1z2y76i2f6frwmmac9a6dg0sg-dart-2.0.0...
/nix/store/vfdx2dk1z2y76i2f6frwmmac9a6dg0sg-dart-2.0.0
/nix/store/5vpkly9ld3rijij8k67w1sgvyl18vq73-dart-1.24.3
```
