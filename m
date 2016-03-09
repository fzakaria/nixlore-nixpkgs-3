From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chrome segfault
Date: Wed, 09 Mar 2016 04:35:06 +0000
Message-ID: <13782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13782
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: Linux thinkpad 4.4.4 #1-NixOS SMP Thu Mar 3 23:10:04 UTC 2016 x86_64 GNU/Linux
- System: 16.09pre78286.0bf8a1a (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre78286.0bf8a1a
## Describe your issue here

```
$ google-chrome-stable 
/nix/store/r00jl99gg6f2dgwlv1p5yz5pw6isgy84-google-chrome-47.0.2526.106/share/google/chrome/google-chrome: line 15: 11757 Segmentation fault      grep ^flags /proc/cpuinfo
     11758                       | grep -qs sse2
This computer can no longer run Google Chrome because its hardware is no longer supported.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13782
