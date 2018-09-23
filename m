From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.conduit-extra broken on master
Date: Sun, 23 Sep 2018 12:28:41 +0000
Message-ID: <47218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47218
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

One test case fails in latest hydra eval on master (d9f7d27ef54): https://hydra.nixos.org/build/81861609
This breaks many other Haskell packages.

Failure looks non-deterministic, builds fine (in a sandbox) on my local x86_64-linux system, same nixpkgs revision.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47218
