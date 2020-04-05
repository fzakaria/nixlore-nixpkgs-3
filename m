From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xfce: add update script
Date: Sun, 05 Apr 2020 21:10:20 +0000
Message-ID: <84292.c609483704@nixpkgs.nixlore.dev>
In-Reply-To: <84292@nixpkgs.nixlore.dev>
References: <84292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84292#issuecomment-609483704
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update script is functional now.

It is able to update packages from the xfce git server, from github, and from the xfce archive site.

All Xfce packages has an update script, except the following:

- `pkgs/desktops/xfce/panel-plugins/xfce4-vala-panel-appmenu-plugin/appmenu-gtk-module.nix`, which is auxiliary for `xfce4-vala-panel-appmenu-plugin` and does not have an entry in `xfce`
- `pkgs/desktops/xfce/panel-plugins/xfce4-dockbarx-plugin.nix`, which uses a commit id in the derivation
- `pkgs/desktops/xfce/panel-plugins/xfce4-namebar-plugin.nix`, which uses a commit id in the derivation
- `pkgs/desktops/xfce/panel-plugins/xfce4-hardware-monitor-plugin.nix`, which is archived
