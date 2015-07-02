From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xfce4-power-man crash on resume from suspend
Date: Thu, 02 Jul 2015 05:04:08 +0000
Message-ID: <8595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8595
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[62274.715123] xfce4-power-man[17665]: segfault at 0 ip 00007f40a8cfe35a sp 00007ffd4e6eb828 error 4 in libc-2.21.so[7f40a8c7f000+196000]
```

Nix config: https://github.com/andrewrk/dotfiles/blob/d4f2b5bd5e4254b6f37738815890a0e075c0f441/nixconfigs/configuration.nix

nixos-version: 15.06pre64030.e1af50c (Dingo)
still happening with: 15.06pre65267.6ad8fab (Dingo)

This happens reliably - every time I resume from suspend.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8595
