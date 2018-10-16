From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speedtest-cli: move to pythonPackages, add to home-assistant
Date: Tue, 16 Oct 2018 22:58:23 +0000
Message-ID: <48596.c430430175@nixpkgs.nixlore.dev>
In-Reply-To: <48596@nixpkgs.nixlore.dev>
References: <48596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48596#issuecomment-430430175
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48596&attempt_id=caa3ad0f-15e4-4d8e-aa45-cc54fa999589)

Attempted: python3Packages.speedtest-cli

Partial log (click to expand)
```
/build/speedtest-cli-2.0.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k8v004cf6bx748q0q2nadqvvg7q14qcy-python3.6-speedtest-cli-2.0.2
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k8v004cf6bx748q0q2nadqvvg7q14qcy-python3.6-speedtest-cli-2.0.2/lib  /nix/store/k8v004cf6bx748q0q2nadqvvg7q14qcy-python3.6-speedtest-cli-2.0.2/bin
patching script interpreter paths in /nix/store/k8v004cf6bx748q0q2nadqvvg7q14qcy-python3.6-speedtest-cli-2.0.2
checking for references to /build in /nix/store/k8v004cf6bx748q0q2nadqvvg7q14qcy-python3.6-speedtest-cli-2.0.2...
wrapping `/nix/store/k8v004cf6bx748q0q2nadqvvg7q14qcy-python3.6-speedtest-cli-2.0.2/bin/speedtest'...
wrapping `/nix/store/k8v004cf6bx748q0q2nadqvvg7q14qcy-python3.6-speedtest-cli-2.0.2/bin/speedtest-cli'...
/nix/store/k8v004cf6bx748q0q2nadqvvg7q14qcy-python3.6-speedtest-cli-2.0.2
```
