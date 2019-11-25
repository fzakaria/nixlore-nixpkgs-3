From: "ilikeavocadoes" <ilikeavocadoes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pcsx2 fails to build
Date: Mon, 25 Nov 2019 11:06:23 +0000
Message-ID: <74132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74132
X-GitHub-Login: ilikeavocadoes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
pcsx2 fails to build on master, unstable and stable.

**To Reproduce**
In nixpkgs repo:
```
git checkout master
git pull
nix-build . -A pcsx2
```

**Expected behavior**
The app should build without an error.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.84, NixOS, 19.09.1300.08e503bac6d (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1300.08e503bac6d, nixos-unstable-20.03pre200231.7827d3f4497, nixos-previous-18.09.2519.2aa505b77c0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74132
