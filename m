From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networking.wireless nixos module name leads to confusion
Date: Fri, 22 Nov 2019 21:58:09 +0000
Message-ID: <73942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73942
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`networking.wireless` makes it sound like you need it enabled for wifi, this is not the case and most wifi users probably want `networking.networkmanager` instead.

I propose we rename this option set to `networking.wpa_supplicant` (while providing an alias for backwards) compat, and change all the documentation to reflect the new naming.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: networking.wireless networking.networkmanager
```

cc @jtojnar @flokli @symphorien @worldofpeace @peterhoeg @dtzWill

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73942
