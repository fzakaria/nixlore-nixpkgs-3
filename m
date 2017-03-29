From: "noisecrew" <noisecrew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Adding fvwm to the list of available window managers. [needs attention]
Date: Wed, 29 Mar 2017 06:30:00 +0000
Message-ID: <24435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24435
X-GitHub-Login: noisecrew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello;
trying to add 
```
    xserver.desktopManager.default = "none";
    xserver.desktopManager.fvwm.enable = false;
    xserver.windowManager.default = "fvwm";
    xserver.windowManager.fvwm.enable = true;

```

causes to return errors about the service doesn't exist. So please add them.
this option is needed to set fvwm for display-managers like lightdm or sddm.
Thanks


* Linux noisecrew 4.9.17 #1-NixOS SMP Wed Mar 22 11:44:07 UTC 2017 x86_64 GNU/Linux

* nix-env (Nix) 1.11.8

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24435
