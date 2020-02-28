From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 70-u2f.rules:Unknown group 'plugdev'
Date: Fri, 28 Feb 2020 22:18:43 +0000
Message-ID: <81326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81326
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I see the following in my logs: 
```
Feb 28 14:15:19 foucault systemd-udevd[756]: /nix/store/pqiafng4b12n0i506ykkvn6rdj1qpnh5-udev-rules/70-u2f.rules:20 Unknown group 'plugdev', ignoring
Feb 28 14:15:19 foucault systemd-udevd[756]: /nix/store/pqiafng4b12n0i506ykkvn6rdj1qpnh5-udev-rules/70-u2f.rules:23 Unknown group 'plugdev', ignoring
Feb 28 14:15:19 foucault systemd-udevd[756]: /nix/store/pqiafng4b12n0i506ykkvn6rdj1qpnh5-udev-rules/70-u2f.rules:26 Unknown group 'plugdev', ignoring
Feb 28 14:15:19 foucault systemd-udevd[756]: /nix/store/pqiafng4b12n0i506ykkvn6rdj1qpnh5-udev-rules/70-u2f.rules:29 Unknown group 'plugdev', ignoring
Feb 28 14:15:19 foucault systemd-udevd[756]: /nix/store/pqiafng4b12n0i506ykkvn6rdj1qpnh5-udev-rules/70-u2f.rules:32 Unknown group 'plugdev', ignoring
Feb 28 14:15:19 foucault systemd-udevd[756]: /nix/store/pqiafng4b12n0i506ykkvn6rdj1qpnh5-udev-rules/70-u2f.rules:35 Unknown group 'plugdev', ignoring
Feb 28 14:15:19 foucault systemd-udevd[756]: /nix/store/pqiafng4b12n0i506ykkvn6rdj1qpnh5-udev-rules/70-u2f.rules:38 Unknown group 'plugdev', ignoring
Feb 28 14:15:19 foucault systemd-udevd[756]: /nix/store/pqiafng4b12n0i506ykkvn6rdj1qpnh5-udev-rules/70-u2f.rules:41 Unknown group 'plugdev', ignoring
Feb 28 14:15:19 foucault systemd-udevd[756]: /nix/store/pqiafng4b12n0i506ykkvn6rdj1qpnh5-udev-rules/70-u2f.rules:44 Unknown group 'plugdev', ignoring
Feb 28 14:15:19 foucault systemd-udevd[756]: /nix/store/pqiafng4b12n0i506ykkvn6rdj1qpnh5-udev-rules/70-u2f.rules:47 Unknown group 'plugdev', ignoring
Feb 28 14:15:19 foucault systemd-udevd[756]: /nix/store/pqiafng4b12n0i506ykkvn6rdj1qpnh5-udev-rules/70-u2f.rules:50 Unknown group 'plugdev', ignoring
Feb 28 14:15:19 foucault systemd-udevd[756]: /nix/store/pqiafng4b12n0i506ykkvn6rdj1qpnh5-udev-rules/70-u2f.rules:53 Unknown group 'plugdev', ignoring
Feb 28 14:15:19 foucault systemd-udevd[756]: /nix/store/pqiafng4b12n0i506ykkvn6rdj1qpnh5-udev-rules/70-u2f.rules:56 Unknown group 'plugdev', ignoring
Feb 28 14:15:19 foucault systemd-udevd[756]: /nix/store/pqiafng4b12n0i506ykkvn6rdj1qpnh5-udev-rules/70-u2f.rules:59 Unknown group 'plugdev', ignoring
Feb 28 14:15:19 foucault systemd-udevd[756]: /nix/store/pqiafng4b12n0i506ykkvn6rdj1qpnh5-udev-rules/70-u2f.rules:62 Unknown group 'plugdev', ignoring
Feb 28 14:15:19 foucault systemd-udevd[756]: /nix/store/pqiafng4b12n0i506ykkvn6rdj1qpnh5-udev-rules/70-u2f.rules:63 Unknown group 'plugdev', ignoring
Feb 28 14:15:19 foucault systemd-udevd[756]: /nix/store/pqiafng4b12n0i506ykkvn6rdj1qpnh5-udev-rules/70-u2f.rules:66 Unknown group 'plugdev', ignoring
Feb 28 14:15:19 foucault systemd-udevd[756]: /nix/store/pqiafng4b12n0i506ykkvn6rdj1qpnh5-udev-rules/70-u2f.rules:69 Unknown group 'plugdev', ignoring
Feb 28 14:15:19 foucault systemd-udevd[756]: /nix/store/pqiafng4b12n0i506ykkvn6rdj1qpnh5-udev-rules/70-u2f.rules:72 Unknown group 'plugdev', ignoring
```

**To Reproduce**
Steps to reproduce the behavior:
1. unplug and replug power on my laptop

**Expected behavior**
No errors.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.6, NixOS, 20.09.git.4456063a13f (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-20.09pre215024.e97dfe73bba"`
 - channels(bemeurer): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: 
# a list of nixos modules affected by the problem
module: u2f
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81326
