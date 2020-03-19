From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keybase-gui 5.3 broken
Date: Thu, 19 Mar 2020 09:53:06 +0000
Message-ID: <82930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82930
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Since the update to 5.3 (#82740) I'm getting the following error when running keybase-gui:
```
segmentation fault (core dumped)  keybase-gui
```

It's apparently an upstream issue: https://github.com/keybase/client/issues/23018

**To Reproduce**
Update to the latest keybase-gui version on `nixos-unstable` and try to run it.

**Expected behavior**
keybase-gui should start without error.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.9, NixOS, 20.09pre217446.ddf87fb1baf (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-20.09pre217446.ddf87fb1baf, home-manager"`
 - channels(felschr): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: keybase-gui
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82930
