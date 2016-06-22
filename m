From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: adwaita icon theme system path
Date: Wed, 22 Jun 2016 22:39:49 +0000
Message-ID: <16434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16434
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adwaita icon theme not linked into system path

```
 $ ls /run/current-system/sw/share/icons 
hicolor  jamin.svg  Numix  Numix-Light

 $ ls /nix/store/*adwaita-icon-theme*/share/icons
Adwaita
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16434
