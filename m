From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rainloop-standard: wrong licence and package name
Date: Sat, 23 Nov 2019 10:14:54 +0000
Message-ID: <73956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73956
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Both `rainloop-community` and `rainloop-standard` are listed as being licensed under AGPLv3 but only the community edition actually is :
* https://www.rainloop.net/licensing/
* https://www.rainloop.net/purchase/

Moreover, the _package name_ for the standard variant is invalid as it contain two dashes between name and version. Some tools ([for example Repology](https://repology.org/log/1648667)) can't parse it properly.

**To Reproduce**
Consult https://nixos.org/nixos/packages.html?channel=nixpkgs-unstable&query=rainloop-standard

**Expected behavior**
`rainloop-standard` license should be unfree and its package name should not contain two consecutive dashes between name and version.

**Screenshots**
N/A

**Additional context**
N/A

**Metadata**
N/A

**Maintainer information:**
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: rainloop-standard
# a list of nixos modules affected by the problem
module:
```

Friendly ping to @dasJ as maintainer.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73956
