From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: eject tries to use /bin/umount
Date: Wed, 29 Mar 2017 22:52:00 +0000
Message-ID: <24456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24456
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I tried to eject a mounted USB storage volume...
```
eject: unable to exec /bin/umount of `/mnt'
eject: unmount of `/mnt' failed
```


### Steps to reproduce
1. Plug in USB stick
2. Mount USB stick manually
3. `eject /dev/sdX`


## Technical details
- System: 17.03beta617.f3a9ccc (Gorilla)
- Nix version: nix-env (Nix) 1.11.8
- Nixpkgs version: "17.03beta617.f3a9ccc"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24456
