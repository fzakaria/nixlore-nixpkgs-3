From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdm: refactor to properly handle wayland sessions
Date: Sun, 19 Jan 2020 01:36:38 +0000
Message-ID: <76985.r344970828@nixpkgs.nixlore.dev>
In-Reply-To: <76985@nixpkgs.nixlore.dev>
References: <76985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76985#pullrequestreview-344970828
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I started sway in a vm with
```
services.xserver.enable = true;
  services.xserver.displayManager.gdm.enable = true;
  programs.sway.enable = true;
  environment.systemPackages = [ pkgs.dmenu ];
  programs.gnome-terminal.enable = true;
  programs.dconf.enable = true;
```

from gdm.

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
