From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Default window manager (pantheon) not found.
Date: Thu, 22 Aug 2019 00:31:51 +0000
Message-ID: <67224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67224
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

**To Reproduce**
Steps to reproduce the behavior:
1. Add `services.xserver.desktopManager.pantheon.enable = true` to `configuration.nix`
2. `sudo nixos-rebuild switch` errors `Default window manager (pantheon) not found.`

**Expected behavior**
NixOS starts using Pantheon, probably requiring a reboot.

**Additional context**
I recall getting around this issue in the past, but either way the error message is unhelpful.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.8, NixOS, 19.03.git.e36f91f (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(ajanse): `"unstable-19.09pre188690.8746c77a383"`
 - channels(root): `"nixos-19.03.173172.a607a931f6f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
- nixos/modules/services/x11/window-managers
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67224
