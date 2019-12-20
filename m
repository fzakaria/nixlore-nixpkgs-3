From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lmms: 1.2.0-rc7 is crashing (not starting at all)
Date: Fri, 20 Dec 2019 02:35:20 +0000
Message-ID: <76074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76074
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
lmms does not seem to work anymore.

**To Reproduce**

```
$ nix-shell -p lmms --run lmms
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

/tmp/nix-shell-24710-0/rc: line 1: 24727 Aborted                 (core dumped) lmms
```
**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
error: attribute 'nixpkgs' in selection path 'nixpkgs.nix-info' not found
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - lmms
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76074
