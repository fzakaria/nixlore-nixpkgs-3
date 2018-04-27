From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tracker-miners: switch to meson, some tweaks
Date: Fri, 27 Apr 2018 02:39:26 +0000
Message-ID: <39534.rc184579929@nixpkgs.nixlore.dev>
In-Reply-To: <39534.rc184397121@nixpkgs.nixlore.dev>
References: <39534@nixpkgs.nixlore.dev> <39534.rc184397121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39534#discussion_r184579929
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/tracker-miners/default.nix b/pkgs/desktops/gnome-3/core/tracker-miners/default.nix
> @@ -1,47 +1,101 @@
> [...]
> +    poppler
> +    taglib
> +    upower
>    ];
>  
> -  LANG = "en_US.UTF-8"; # for running tests
> -
> -  doCheck = true;

Opened an issue about it, we can probably ignore the tests for now https://bugzilla.gnome.org/show_bug.cgi?id=795594
