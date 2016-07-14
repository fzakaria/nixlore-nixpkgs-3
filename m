From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glfw: 3.1.2 -> 3.2
Date: Thu, 14 Jul 2016 01:13:48 +0000
Message-ID: <16936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16936
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Built on NixOS with `nix-build -A`.
- Tested library as a dependency of a simple game.
- Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16936
base-commit: 48cf70c03e45bea5638d8b3959dfe6a009981b6d
