From: "ivanovsaleksejs" <ivanovsaleksejs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ktorrent fails to start on 19.09
Date: Tue, 19 Nov 2019 14:12:16 +0000
Message-ID: <73760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73760
X-GitHub-Login: ivanovsaleksejs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On 19.09 ktorrent fails to start, it dumps an error:

> qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
> This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

**To Reproduce**
Steps to reproduce the behavior:
1. Install ktorrent on 19.09.
2. Launch ktorrent.

**Expected behavior**
ktorrent should run without problems. It worked on 19.03.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.84, NixOS, 19.09.1292.e1843646b04 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1292.e1843646b04"`
 - channels(aleksejs): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73760
