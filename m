From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncthing: 1.4.2 -> 1.5.0, install desktop menu link to GUI
Date: Wed, 01 Apr 2020 12:51:02 +0000
Message-ID: <83974.rc401589515@nixpkgs.nixlore.dev>
In-Reply-To: <83974.patch.d7a04e5ef81f@nixpkgs.nixlore.dev>
References: <83974@nixpkgs.nixlore.dev> <83974.patch.d7a04e5ef81f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83974#discussion_r401589515
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
> @@ -5,6 +5,7 @@ let
>      buildGoModule rec {
>        version = "1.4.0";
>        name = "${stname}-${version}";

is name still needed ?
