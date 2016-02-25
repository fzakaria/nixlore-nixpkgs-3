From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The bluedevil shows no adapters when using KDE5 on 15.09 branch
Date: Thu, 25 Feb 2016 03:49:01 +0000
Message-ID: <13417.c188592577@nixpkgs.nixlore.dev>
In-Reply-To: <13417@nixpkgs.nixlore.dev>
References: <13417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13417#issuecomment-188592577
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifically referring to this line:

```
    bluez-bluetooth = if config.services.xserver.desktopManager.kde4.enable then pkgs.bluez else pkgs.bluez5;
```

At https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/hardware/bluetooth.nix#L5
