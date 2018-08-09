From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide: enable working, fix fixable, disable broken tests
Date: Thu, 09 Aug 2018 17:53:55 +0000
Message-ID: <44825.rc209022614@nixpkgs.nixlore.dev>
In-Reply-To: <44825.patch.411ef0e0f91b@nixpkgs.nixlore.dev>
References: <44825@nixpkgs.nixlore.dev> <44825.patch.411ef0e0f91b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44825#discussion_r209022614
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gnome-keyring/default.nix b/pkgs/desktops/gnome-3/core/gnome-keyring/default.nix
> @@ -22,14 +22,11 @@ stdenv.mkDerivation rec {
>      pango gcr gdk_pixbuf atk p11-kit
>    ];
>  
> -  # In 3.20.1, tests do not support Python 3
> -  checkInputs = [ dbus python2 ];

Could you keep the comment?
