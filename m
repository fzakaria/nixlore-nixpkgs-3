From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tests/containers-imperative.nix broken
Date: Wed, 21 Aug 2019 06:09:33 +0000
Message-ID: <67174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67174
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Imperative container test broken
https://hydra.nixos.org/build/98994622

**To Reproduce**
`nix-build nixos/tests/containers-imperative.nix`

**Additional context**
Bisect reveals #66846 as the cause

cc @uvNikita

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67174
