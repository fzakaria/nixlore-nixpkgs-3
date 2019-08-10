From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncthing: 1.1.4 -> 1.2.1
Date: Sat, 10 Aug 2019 10:44:25 +0000
Message-ID: <66375.rc312698859@nixpkgs.nixlore.dev>
In-Reply-To: <66375.rc312611490@nixpkgs.nixlore.dev>
References: <66375@nixpkgs.nixlore.dev> <66375.rc312611490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66375#discussion_r312698859
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
> @@ -3,14 +3,14 @@
>  let
>    common = { stname, target, postInstall ? "" }:
>      buildGoPackage rec {

ah sure: http://paste.krebsco.de/9mntuseY/+inline
