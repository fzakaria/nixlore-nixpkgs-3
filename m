From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eiskaltdcpp: mark linux only
Date: Mon, 24 Sep 2018 12:43:44 +0000
Message-ID: <47148.c423961629@nixpkgs.nixlore.dev>
In-Reply-To: <47148@nixpkgs.nixlore.dev>
References: <47148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47148#issuecomment-423961629
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47148&attempt_id=8a6f95be-6d66-46eb-8395-4287e9d102f3)

Attempted: eiskaltdcpp

Partial log (click to expand)
```
/nix/store/nz1661jfm8r8454dwm2c8nkdmm1s2k9a-eiskaltdcpp-2.2.10/share/eiskaltdcpp/update_geoip: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/nz1661jfm8r8454dwm2c8nkdmm1s2k9a-eiskaltdcpp-2.2.10/share/eiskaltdcpp/examples/amr.en_US.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/nz1661jfm8r8454dwm2c8nkdmm1s2k9a-eiskaltdcpp-2.2.10/share/eiskaltdcpp/examples/audacious.en_US.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/nz1661jfm8r8454dwm2c8nkdmm1s2k9a-eiskaltdcpp-2.2.10/share/eiskaltdcpp/examples/deadbeef.ru_RU.UTF-8.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/nz1661jfm8r8454dwm2c8nkdmm1s2k9a-eiskaltdcpp-2.2.10/share/eiskaltdcpp/examples/mod.amarok.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/nz1661jfm8r8454dwm2c8nkdmm1s2k9a-eiskaltdcpp-2.2.10/share/eiskaltdcpp/examples/mpc.en_US.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/nz1661jfm8r8454dwm2c8nkdmm1s2k9a-eiskaltdcpp-2.2.10/share/eiskaltdcpp/examples/mpris_now_playing.en_US.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/nz1661jfm8r8454dwm2c8nkdmm1s2k9a-eiskaltdcpp-2.2.10/share/eiskaltdcpp/examples/qmmp.ru_RU.UTF-8.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/nz1661jfm8r8454dwm2c8nkdmm1s2k9a-eiskaltdcpp-2.2.10/share/eiskaltdcpp/examples/rhythmbox.en_US.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/nz1661jfm8r8454dwm2c8nkdmm1s2k9a-eiskaltdcpp-2.2.10...
```
