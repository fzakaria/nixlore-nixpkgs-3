From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: geopy not installing for Python 3.7
Date: Sun, 10 Nov 2019 11:28:49 +0000
Message-ID: <73155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73155
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
geopy is not available for Python 3.7 when installing from nixpkgs

```
error: geopy-1.20.0 not supported for interpreter python3.7
```

**To Reproduce**
Steps to reproduce the behavior:
```
nix-env -iA nixos.python37Packages.geopy                                                                                                               
```

**Expected behavior**
Geopy 2.0 should be installed since Python version is 3.7

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

```
% nix run nixpkgs.nix-info -c nix-info -m                                                                                                                ~
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.81, NixOS, 20.03pre200231.7827d3f4497 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(arsleust): `"home-manager"`
 - channels(root): `"nixos-20.03pre200231.7827d3f4497"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73155
