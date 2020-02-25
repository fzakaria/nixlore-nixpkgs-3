From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tlp: bump to 1.3.1 needed
Date: Tue, 25 Feb 2020 19:47:17 +0000
Message-ID: <81049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81049
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Our current version of tlp, 1.2.1, is ancient and misses the large number of fixes in versions 1.3.0 and 1.3.1. A bump is warranted, but is nontrivial since a lot has changed.

**Additional context**
https://github.com/linrunner/TLP/releases

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
    - tlp
# a list of nixos modules affected by the problem
module:
    - services.tlp
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81049
