From: "dunklecat" <dunklecat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 19.09 TeXstudio doesn't start
Date: Sun, 06 Oct 2019 09:26:01 +0000
Message-ID: <70511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70511
X-GitHub-Login: dunklecat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Trying to start `texstudio` led to an abort with this error
`qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.`
This happened after the 19.03 to 19.09 update.

**To Reproduce**
Steps to reproduce the behavior:
1. Use 19.09 channel
2. Install texstudio
3. Try to start it

**Expected behavior**

The application starts without problems

**Metadata**

`▶ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.2, NixOS, 19.09beta606.3ba0d9f75cc (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09beta606.3ba0d9f75cc, nixos1903-19.03.173553.6420e2649fa, nixos1909-19.09beta606.3ba0d9f75cc"`
 - channels(dunklecat): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos``

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70511
