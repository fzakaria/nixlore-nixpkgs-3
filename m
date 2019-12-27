From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sway: display manager integration fails with gdm
Date: Fri, 27 Dec 2019 14:11:51 +0000
Message-ID: <76576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76576
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Sway is not shown in session list with GDM as the display manager.

**To Reproduce**
Steps to reproduce the behavior:
1. Enable GDM
2. Enable Sway

**Expected behavior**
With #75363 merged, it should be shown on the list.

**Metadata**

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.6, NixOS, 20.03pre206438.a06925d8c60 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre206438.a06925d8c60"`
 - channels(ely): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

Maintainer information:
```yaml
module:
 - sway
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76576
