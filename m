From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-sys: remove obsolete dependency
Date: Thu, 28 Mar 2019 11:41:50 +0000
Message-ID: <58467.rc269962237@nixpkgs.nixlore.dev>
In-Reply-To: <58467.rc269929465@nixpkgs.nixlore.dev>
References: <58467@nixpkgs.nixlore.dev> <58467.rc269929465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58467#discussion_r269962237
X-GitHub-Login: peti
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

We don't have more than one version of any given R package in Nixpkgs.

Generally speaking, those overrides affect the (one) package with that particular attribute name.
