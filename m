From: "noonien" <noonien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt5.qttools binaries are not wrapped
Date: Wed, 15 Apr 2020 15:11:13 +0000
Message-ID: <85306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85306
X-GitHub-Login: noonien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm trying to get QtDesigner to run, however, i'm getting the following error:
```
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted (core dumped)
```

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p qt5.qttools`
2. `designer`

**Expected behavior**
`designer` should run correctly.

**Notify maintainers**
@ttuegel 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.32, NixOS, 19.09.2405.f6c1d3b113c (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-19.09.2405.f6c1d3b113c, nixos-unstable-20.09pre221322.8686922e68d"`
 - channels(george): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85306
