From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.typing-booster-unwrapped: 2.1.2 -> 2.1.3
Date: Sat, 10 Nov 2018 00:17:57 +0000
Message-ID: <50090.c437534904@nixpkgs.nixlore.dev>
In-Reply-To: <50090@nixpkgs.nixlore.dev>
References: <50090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50090#issuecomment-437534904
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50090&attempt_id=54bb32f2-c070-4d3e-8b06-2d1df4f389ee)

Attempted: ibus-engines.typing-booster-unwrapped

Partial log (click to expand)
```
Wrapping program /nix/store/agql2k3s8dxa8mglhapy4088q4gi3zxp-ibus-typing-booster-2.1.3/libexec/ibus-engine-typing-booster
shrinking RPATHs of ELF executables and libraries in /nix/store/agql2k3s8dxa8mglhapy4088q4gi3zxp-ibus-typing-booster-2.1.3
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/agql2k3s8dxa8mglhapy4088q4gi3zxp-ibus-typing-booster-2.1.3/libexec  /nix/store/agql2k3s8dxa8mglhapy4088q4gi3zxp-ibus-typing-booster-2.1.3/bin
patching script interpreter paths in /nix/store/agql2k3s8dxa8mglhapy4088q4gi3zxp-ibus-typing-booster-2.1.3
/nix/store/agql2k3s8dxa8mglhapy4088q4gi3zxp-ibus-typing-booster-2.1.3/libexec/.ibus-engine-typing-booster-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/agql2k3s8dxa8mglhapy4088q4gi3zxp-ibus-typing-booster-2.1.3/libexec/.ibus-setup-typing-booster-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/agql2k3s8dxa8mglhapy4088q4gi3zxp-ibus-typing-booster-2.1.3/bin/.emoji-picker-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/agql2k3s8dxa8mglhapy4088q4gi3zxp-ibus-typing-booster-2.1.3...
/nix/store/agql2k3s8dxa8mglhapy4088q4gi3zxp-ibus-typing-booster-2.1.3
```
