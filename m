From: "iAmMrinal0" <iAmMrinal0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 19.09 Rescuetime doesn't start
Date: Fri, 11 Oct 2019 04:36:05 +0000
Message-ID: <70951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70951
X-GitHub-Login: iAmMrinal0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

[1]    4981 abort (core dumped)  rescuetime
```

**To Reproduce**
Steps to reproduce the behavior:
1. use 19.09 channel
2. Install rescuetime
3. try to start it

**Expected behavior**
The application should start without problems.

**Additional context**
Related #65399

**Metadata**
```
- system: `"x86_64-linux"`
 - host os: `Linux 4.19.78, NixOS, 19.09.741.dbad7c7d59f (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(iammrinal0): `"home-manager-19.03"`
 - channels(root): `"nixos-19.09.741.dbad7c7d59f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: rescuetime
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70951
