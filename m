From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Keyboard backlight doesn't work
Date: Sat, 13 Apr 2019 20:48:56 +0000
Message-ID: <59421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59421
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The keyboard backlight has never worked under NixOS but perfectly works under my Windows 10 partition

The backlight is always powered on at full brightness in blue

I can change the state (only until the next poweroff) if I :

1. start under Windows 10
2. change the brightness, the color or turn it off
3. restart my laptop

In this case, the keyboard backlight remains in the state (brightness, color and on / off) given under Windows 10 before the reboot

I have a [Gigabyte Sabre 15](https://www.gigabyte.com/Laptop/Sabre-15)

I don't know what kind of information i need to give to solve this problem

### Steps to reproduce

I don't really know ¯\\_(ツ)_/¯

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.110, NixOS, 18.09.2474.222950952f1 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(pinage404): `"nixos-18.09.2505.46d3867a08a, nixos-unstable-19.09pre174426.acbdaa569f4, unstable"`
 - channels(root): `"nixos-18.09.2505.46d3867a08a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59421
