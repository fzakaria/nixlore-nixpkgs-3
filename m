From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freedesktop modules: init
Date: Wed, 15 Aug 2018 11:06:38 +0000
Message-ID: <45058.rc210236353@nixpkgs.nixlore.dev>
In-Reply-To: <45058.rc210232347@nixpkgs.nixlore.dev>
References: <45058@nixpkgs.nixlore.dev> <45058.rc210232347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45058#discussion_r210236353
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/environment.nix b/nixos/modules/programs/environment.nix
> @@ -38,9 +38,6 @@ in
>          QT_PLUGIN_PATH = [ "/lib/qt4/plugins" "/lib/kde4/plugins" ];
>          QTWEBKIT_PLUGIN_PATH = [ "/lib/mozilla/plugins/" ];
>          GTK_PATH = [ "/lib/gtk-2.0" "/lib/gtk-3.0" ];
> -        XDG_CONFIG_DIRS = [ "/etc/xdg" ];

Whoops, left over from when I did try having a base-directories module.
