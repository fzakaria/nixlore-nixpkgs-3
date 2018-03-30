From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox 5.2.8 gui segfaults
Date: Fri, 30 Mar 2018 17:41:33 +0000
Message-ID: <38139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38139
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```

> /nix/store/fi32j96s938iy38cf2rbcqpsl6fagr58-virtualbox-5.2.8/bin/VirtualBox 
Segmentation fault

> dmesg | tail
[ 1171.148871] VirtualBox[6716]: segfault at 1 ip 00007fa708104b26 sp 00007fff965de108 error 4 in libQt5XcbQpa.so.5.10.0[7fa7080ac000+124000]

```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.12, NixOS, 18.09pre133621.56fb68dcef4 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.09pre133621.56fb68dcef4"`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38139
