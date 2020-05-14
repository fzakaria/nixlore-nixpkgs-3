From: "Soundtoxin" <Soundtoxin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE Connect non-functional on Sway
Date: Thu, 14 May 2020 02:04:12 +0000
Message-ID: <87785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87785
X-GitHub-Login: Soundtoxin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I can't get my machine to show up on my phone on the pairing screen, nor does it show as available when I manually enter its ip or hostname on my phone.

**To Reproduce**
Steps to reproduce the behavior:
1. install sway and kdeconnect
2. run `kdeconnect-indicator` or `kdeconnect-cli -l`
3. if `kdeconnect-indicator`, right click the new icon on your panel and select "configure" with the arrow keys, then press enter (something is wonky and the window may just disappear if you move your mouse to select it)

**Expected behavior**
I should've seen my other device available in the list to pair with.

**Additional context**
I heard from someone that the issue may be dbus related
An Android phone + accompanying app may be needed for testing this.

**Notify maintainers**

@FRidh

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.118, NixOS, 20.09pre223023.fce7562cf46 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.09pre225264.683c68232e9"`
 - channels(brad): `"home-manager, nixos-20.09pre225264.683c68232e9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: kdeconnect
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87785
