From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero-gui: 0.13.0.3 -> 0.13.0.4
Date: Sat, 17 Nov 2018 02:37:28 +0000
Message-ID: <50485.c439581162@nixpkgs.nixlore.dev>
In-Reply-To: <50485@nixpkgs.nixlore.dev>
References: <50485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50485#issuecomment-439581162
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50485&attempt_id=b1b6f06b-ea14-4cc7-bc30-7fb593a4a5f4)

Attempted: monero-gui

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/6zbdx6vwy35fwvgbd7g24gpk08yl742c-monero-gui-0.13.0.4
shrinking /nix/store/6zbdx6vwy35fwvgbd7g24gpk08yl742c-monero-gui-0.13.0.4/bin/monero-wallet-gui
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6zbdx6vwy35fwvgbd7g24gpk08yl742c-monero-gui-0.13.0.4/bin
patching script interpreter paths in /nix/store/6zbdx6vwy35fwvgbd7g24gpk08yl742c-monero-gui-0.13.0.4
checking for references to /build in /nix/store/6zbdx6vwy35fwvgbd7g24gpk08yl742c-monero-gui-0.13.0.4...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/6zbdx6vwy35fwvgbd7g24gpk08yl742c-monero-gui-0.13.0.4
```
