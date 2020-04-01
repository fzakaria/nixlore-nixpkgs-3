From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncthing: 1.4.2 -> 1.5.0, install desktop menu link to GUI
Date: Wed, 01 Apr 2020 14:58:20 +0000
Message-ID: <83974.rc401681848@nixpkgs.nixlore.dev>
In-Reply-To: <83974.rc401589515@nixpkgs.nixlore.dev>
References: <83974@nixpkgs.nixlore.dev> <83974.rc401589515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83974#discussion_r401681848
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
> @@ -5,6 +5,7 @@ let
>      buildGoModule rec {
>        version = "1.4.0";
>        name = "${stname}-${version}";

Name or pname, but I don't want to modify the package any more than necesarry.
