From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quaternion: update, libquotient: init
Date: Mon, 27 Apr 2020 10:11:34 +0000
Message-ID: <84160.rc415685392@nixpkgs.nixlore.dev>
In-Reply-To: <84160.rc408106201@nixpkgs.nixlore.dev>
References: <84160@nixpkgs.nixlore.dev> <84160.rc408106201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84160#discussion_r415685392
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -246,6 +246,7 @@ mapAliases ({
>    libtidy = html-tidy;  # added 2014-12-21
>    libudev = udev; # added 2018-04-25
>    libsexy = throw "libsexy has been removed from nixpkgs, as it's abandoned and no package needed it."; # 2019-12-10
> +  libqmatrixclient = throw "libqmatrixclient was renamed to libQuotient"; # added 2020-04-09

The name of the actual library has changed something that expects `libqmatrixclient` will not work with `libquotient`.
