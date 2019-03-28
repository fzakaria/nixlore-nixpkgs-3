From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-sys: remove obsolete dependency
Date: Thu, 28 Mar 2019 10:05:02 +0000
Message-ID: <58467.rc269929465@nixpkgs.nixlore.dev>
In-Reply-To: <58467.patch.d07c3139ed21@nixpkgs.nixlore.dev>
References: <58467@nixpkgs.nixlore.dev> <58467.patch.d07c3139ed21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58467#discussion_r269929465
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -424,7 +424,6 @@ let
>      showtext = [ pkgs.pkgconfig ];
>      spate = [ pkgs.pkgconfig ];
>      stringi = [ pkgs.pkgconfig ];
> -    sys = [ pkgs.libapparmor ];
>      sysfonts = [ pkgs.pkgconfig ];

I don't know much about our R infrastructure. Are these overrides only for a particular version of the module or do they affect multiple (and potentially older ones)?
