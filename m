From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncthing: 1.1.4 -> 1.2.1
Date: Sat, 10 Aug 2019 08:48:45 +0000
Message-ID: <66375.rc312696139@nixpkgs.nixlore.dev>
In-Reply-To: <66375.rc312611490@nixpkgs.nixlore.dev>
References: <66375@nixpkgs.nixlore.dev> <66375.rc312611490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66375#discussion_r312696139
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
> @@ -3,14 +3,14 @@
>  let
>    common = { stname, target, postInstall ? "" }:
>      buildGoPackage rec {

Ah, I see. Do you have a patch for this? I'll apply it and try it out. The patch above is missing the header, so Git won't apply it.
