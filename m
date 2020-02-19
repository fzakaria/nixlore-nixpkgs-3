From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dnsmasq build failure blocks KDE applications
Date: Wed, 19 Feb 2020 08:22:48 +0000
Message-ID: <80514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80514
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
dnsmasq fails to build, thereby blocking the building of KDE applications

**To Reproduce**
```
$ nix-build -A dnsmasq
```
c65707bc25b252bc7474cb443f4fda1a93a1b12c

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: dnsmasq
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80514
