From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: 1.0.7 -> 1.1.0, according changes
Date: Fri, 27 Apr 2018 19:02:27 +0000
Message-ID: <39512.c385064743@nixpkgs.nixlore.dev>
In-Reply-To: <39512@nixpkgs.nixlore.dev>
References: <39512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39512#issuecomment-385064743
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39512&attempt_id=64e7eed0-5944-46b6-ac8c-f4fe29fa5f37)

Attempted: handbrake

Partial log (click to expand)
```
Wrapping program /nix/store/zm9xip28llyxzizn51mfd9cm8akr858d-handbrake-1.1.0/bin/ghb
Wrapping program /nix/store/zm9xip28llyxzizn51mfd9cm8akr858d-handbrake-1.1.0/bin/HandBrakeCLI
shrinking RPATHs of ELF executables and libraries in /nix/store/zm9xip28llyxzizn51mfd9cm8akr858d-handbrake-1.1.0
shrinking /nix/store/zm9xip28llyxzizn51mfd9cm8akr858d-handbrake-1.1.0/bin/.HandBrakeCLI-wrapped
shrinking /nix/store/zm9xip28llyxzizn51mfd9cm8akr858d-handbrake-1.1.0/bin/.ghb-wrapped
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zm9xip28llyxzizn51mfd9cm8akr858d-handbrake-1.1.0/bin
patching script interpreter paths in /nix/store/zm9xip28llyxzizn51mfd9cm8akr858d-handbrake-1.1.0
checking for references to /build in /nix/store/zm9xip28llyxzizn51mfd9cm8akr858d-handbrake-1.1.0...
/nix/store/zm9xip28llyxzizn51mfd9cm8akr858d-handbrake-1.1.0
```
