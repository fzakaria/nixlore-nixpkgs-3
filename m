From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde/{kate,konqueror,okular}: decrease text mimetype preference
Date: Tue, 28 Apr 2020 02:15:24 +0000
Message-ID: <86147.c620335730@nixpkgs.nixlore.dev>
In-Reply-To: <86147@nixpkgs.nixlore.dev>
References: <86147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86147#issuecomment-620335730
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A VM with
```
services.xserver.enable = true;
services.xserver.desktopManager.plasma5.enable = true;
services.xserver.displayManager.sddm.enable = true;
environment.systemPackages = [ pkgs.firefox ];
```

and the nixos manual desktop file opens in firefox default (and not kate)
