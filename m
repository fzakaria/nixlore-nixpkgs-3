From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dino: Crash when trying to select file do send
Date: Wed, 15 Jan 2020 16:50:01 +0000
Message-ID: <77774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77774
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Dino crashes when trying to select file do send.

Might be an upstream bug.

**To Reproduce**
Steps to reproduce the behavior:
1. open dino
2. click on file chooser icon in a chat

![Screenshot from 2020-01-15 17-46-42](https://user-images.githubusercontent.com/91113/72453208-07f50200-37bf-11ea-87a5-ab21777ef0d9.png)


3. the program crash

```
(dino:13779): GLib-GIO-ERROR **: 17:05:10.780: Settings schema 'org.gtk.Settings.FileChooser' does not contain a key named 'show-type-column'
Trace/breakpoint trap (core dumped
```

**Expected behavior**
being able to send files

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.89, NixOS, 19.09.1861.eb65d1dae62 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-19.09.1861.eb65d1dae62, nixos-hardware, nixos-unstable-20.03pre209091.100012e55bc"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: dino
# a list of nixos modules affected by the problem
module:
```

cc @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77774
