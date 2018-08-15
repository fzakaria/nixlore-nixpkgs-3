From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freedesktop modules: init
Date: Wed, 15 Aug 2018 10:47:11 +0000
Message-ID: <45058.rc210232347@nixpkgs.nixlore.dev>
In-Reply-To: <45058.patch.13e2e19158bc@nixpkgs.nixlore.dev>
References: <45058@nixpkgs.nixlore.dev> <45058.patch.13e2e19158bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45058#discussion_r210232347
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/environment.nix b/nixos/modules/programs/environment.nix
> @@ -38,9 +38,6 @@ in
>          QT_PLUGIN_PATH = [ "/lib/qt4/plugins" "/lib/kde4/plugins" ];
>          QTWEBKIT_PLUGIN_PATH = [ "/lib/mozilla/plugins/" ];
>          GTK_PATH = [ "/lib/gtk-2.0" "/lib/gtk-3.0" ];
> -        XDG_CONFIG_DIRS = [ "/etc/xdg" ];

Where did this go?
