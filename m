From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.pcmanfm-qt: fix default wallpaper
Date: Fri, 19 Jun 2020 09:55:52 +0000
Message-ID: <87623.c646547909@nixpkgs.nixlore.dev>
In-Reply-To: <87623@nixpkgs.nixlore.dev>
References: <87623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87623#issuecomment-646547909
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like that should work, at least in LxQt.

The path is linked: https://github.com/NixOS/nixpkgs/blob/36429a4e59750271ffd2b90836646ac840c45641/nixos/modules/services/x11/desktop-managers/lxqt.nix#L58-L59
And the package is installed unconditionally
https://github.com/NixOS/nixpkgs/blob/36429a4e59750271ffd2b90836646ac840c45641/nixos/modules/services/x11/desktop-managers/lxqt.nix#L53
https://github.com/NixOS/nixpkgs/blob/36429a4e59750271ffd2b90836646ac840c45641/pkgs/desktops/lxqt/default.nix#L85

I am not a fan of using this nexus but I guess it is fine until https://github.com/NixOS/nixpkgs/issues/47173 is resolved.
