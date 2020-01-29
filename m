From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.imbalanced-learn requires scikit-learn>=0.22, fails to install
Date: Wed, 29 Jan 2020 23:13:01 +0000
Message-ID: <78788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78788
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
python3Packages.imbalanced-learn requires scikit-learn>=0.22 but nixpkgs currently has 0.21.3:

```
ERROR: Could not find a version that satisfies the requirement scikit-learn>=0.22 (from imbalanced-learn==0.6.1) (from versions: none)
ERROR: No matching distribution found for scikit-learn>=0.22 (from imbalanced-learn==0.6.1)
```
**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 3.10.0-957.21.2.el7.x86_64, Red Hat Enterprise Linux Server, 7.6 (Maipo)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.1`
 - channels(user): `"nixpkgs-20.03pre203317.8bb98968edf"`
 - nixpkgs: `/u/user/.nix-defexpr/channels/nixpkgs`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python3Packages.imbalanced-learn
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78788
