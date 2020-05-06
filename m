From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncthing: 1.4.2 -> 1.5.0, install desktop menu link to GUI
Date: Wed, 06 May 2020 15:27:51 +0000
Message-ID: <83974.rc420882653@nixpkgs.nixlore.dev>
In-Reply-To: <83974.rc401589515@nixpkgs.nixlore.dev>
References: <83974@nixpkgs.nixlore.dev> <83974.rc401589515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83974#discussion_r420882653
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
> @@ -5,6 +5,7 @@ let
>      buildGoModule rec {
>        version = "1.4.0";
>        name = "${stname}-${version}";

You might as well split it into pname and version while at it.
