From: "drufat" <drufat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to enable the Cinnamon desktop environment?
Date: Sun, 09 Mar 2014 08:35:44 +0000
Message-ID: <1904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1904
X-GitHub-Login: drufat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried 

```
services.xserver = {
    enable = true;
    displayManager.lightdm.enable = true;
    desktopManager.cinnamon.enable = true;
  };
```

but that returns an error that the option cinnamon does not exist in desktopManager. 

I see that cinnamon is already included in 

   https://github.com/NixOS/nixpkgs/tree/master/pkgs/desktops/cinnamon

How can one use it?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1904
