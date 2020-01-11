From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Polkit popup appears after adjusting brightness in xfce
Date: Sat, 11 Jan 2020 13:07:26 +0000
Message-ID: <77485.c573315443@nixpkgs.nixlore.dev>
In-Reply-To: <77485@nixpkgs.nixlore.dev>
References: <77485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77485#issuecomment-573315443
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our fix in g-s-d is pretty simple too
* https://github.com/NixOS/nixpkgs/blob/0f9a4a2e556bd300db9d3f2fe12215d89c927586/pkgs/desktops/gnome-3/core/gnome-settings-daemon/default.nix#L106
* https://github.com/NixOS/nixpkgs/blob/0f9a4a2e556bd300db9d3f2fe12215d89c927586/pkgs/desktops/gnome-3/core/gnome-settings-daemon/global-backlight-helper.patch#L23

expecting there to be a similar situation in xfce-power-manager as @jtojnar mentioned.
