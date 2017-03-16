From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boot.loader.grub.useOSProber doesn't seem to work.
Date: Thu, 16 Mar 2017 20:11:48 +0000
Message-ID: <23958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23958
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Specifying `boot.loader.grub.useOSProber` in my /etc/nixos.configuration.nix and running `nixos-rebuild switch` results in the following error:

```
building Nix...
building the system configuration...
updating GRUB 2 menu...
/nix/store/010yd8jls8w4vcnql4zhjbnyp2yay5pl-bash-4.4-p5/bin/bash: /etc/grub.d/30_os-prober: No such file or directory
```

I'm very new to NixOS so I could be doing something wrong, any help would be appreciated.

* System: 17.09pre102667.2839b10 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.7
* Nixpkgs version: 17.09pre102667.2839b10

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23958
