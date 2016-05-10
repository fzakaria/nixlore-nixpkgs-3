From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] garcosim: Added tracefilegen and tracefilesim
Date: Tue, 10 May 2016 11:34:59 +0000
Message-ID: <15354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15354
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2 very simple C/C++ packages, that unfortunately don't use versioning, so I'm just using the git ref as content addressed dependencies.

These 2 allow one to create memory mutator trace files and then simulate the trace files.

It should work on all platforms, as it's really simple and self contained.

Tested on 15.09.
- Tested using sandboxing (nix.useSandbox on NixOS, or option build-use-sandbox in nix.conf on non-NixOS): nope
- Built on platform(s): NixOS
- Tested compilation of all pkgs that depend on this change using nix-shell -p nox --run "nox-review wip": nope
-  Tested execution of all binary files (usually in ./result/bin/): yes
- Fits CONTRIBUTING.md: I think so.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15354
base-commit: 028cf15b31ac5f9d498084d8deedddd4cec2fd2d
