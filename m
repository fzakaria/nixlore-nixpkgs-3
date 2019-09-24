From: "sebeaumont" <sebeaumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc-8.6.5 fails to install on aarch64 (Ubuntu 18.04.2 LTS)
Date: Tue, 24 Sep 2019 18:45:05 +0000
Message-ID: <69372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69372
X-GitHub-Login: sebeaumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
attempt to install ghc (ghc-8.6.5) fails with:

rts/Libdw.c: error "Please implement set_initial_registers() for your arch"


**To Reproduce**
1. nix-env -i ghc-8.6.5
2. ...
3. ...

**Expected behavior**
Expected ghc-8.6.5 to be built and available

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
 nix run nixpkgs.nix-info -c nix-info -m
error: attribute 'nixpkgs' in selection path 'nixpkgs.nix-info' not found

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69372
