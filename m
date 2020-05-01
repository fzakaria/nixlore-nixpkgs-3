From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin: openexr build failure blocks nixpkgs-unstable
Date: Fri, 01 May 2020 06:39:47 +0000
Message-ID: <86438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86438
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
darwin: openxr build failure blocks nixpkgs-unstable

**To Reproduce**
https://hydra.nixos.org/build/117777551

**Notify maintainers**
cc @NixOS/darwin-maintainers 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- `openexr`
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86438
