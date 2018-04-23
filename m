From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm-mini-greeter: init at 0.3.2
Date: Mon, 23 Apr 2018 05:50:39 +0000
Message-ID: <39153.c383461831@nixpkgs.nixlore.dev>
In-Reply-To: <39153@nixpkgs.nixlore.dev>
References: <39153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39153#issuecomment-383461831
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emmanuelrosa You can choose your session in `~/.dmrc`. Otherwise you can configure the default desktop session in `/etc/nixos/configuration.nix` by for example
```
services.xserver.desktopManager.default = "none";
services.xserver.windowManager.default = "bspwm";
```
in my case using bspwm.
