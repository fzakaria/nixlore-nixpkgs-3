From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: 0.11.1 -> 0.12.0
Date: Wed, 08 Aug 2018 10:25:00 +0000
Message-ID: <44702.c411359965@nixpkgs.nixlore.dev>
In-Reply-To: <44702@nixpkgs.nixlore.dev>
References: <44702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44702#issuecomment-411359965
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44702&attempt_id=6f344e42-f610-47e7-b610-e694b49cad87)

Attempted: qtile

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/mjqhdqz7xn8slszaphami7fwggj9k9hl-qtile-0.12.0
/nix/store/mjqhdqz7xn8slszaphami7fwggj9k9hl-qtile-0.12.0/bin/dqtile-cmd: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
/nix/store/mjqhdqz7xn8slszaphami7fwggj9k9hl-qtile-0.12.0/bin/iqshell: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/mjqhdqz7xn8slszaphami7fwggj9k9hl-qtile-0.12.0...
wrapping `/nix/store/mjqhdqz7xn8slszaphami7fwggj9k9hl-qtile-0.12.0/bin/qshell'...
wrapping `/nix/store/mjqhdqz7xn8slszaphami7fwggj9k9hl-qtile-0.12.0/bin/qtile-top'...
wrapping `/nix/store/mjqhdqz7xn8slszaphami7fwggj9k9hl-qtile-0.12.0/bin/qtile-cmd'...
wrapping `/nix/store/mjqhdqz7xn8slszaphami7fwggj9k9hl-qtile-0.12.0/bin/qtile-run'...
wrapping `/nix/store/mjqhdqz7xn8slszaphami7fwggj9k9hl-qtile-0.12.0/bin/.qtile-wrapped'...
/nix/store/mjqhdqz7xn8slszaphami7fwggj9k9hl-qtile-0.12.0
```
