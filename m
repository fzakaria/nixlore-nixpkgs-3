From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hydra: 100% CPU and RAM consumption in evaluator
Date: Mon, 30 Jan 2017 16:58:42 +0000
Message-ID: <22296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22296
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

There seems to be an issue with how the `pkgs.nginxModules` attribute is defined in `nixpkgs`, and it is causing the Hydra evaluator to consume 100% CPU and memory.  

The details of this issue can be seen in this mail thread:
https://www.mail-archive.com/nix-dev@lists.science.uu.nl/msg30502.html

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22296
