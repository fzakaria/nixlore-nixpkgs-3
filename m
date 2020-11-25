From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dydisnix: init at unstable
Date: Wed, 25 Nov 2020 15:19:19 +0000
Message-ID: <49366.rc530451180@nixpkgs.nixlore.dev>
In-Reply-To: <49366.patch.7ceda4b39a78@nixpkgs.nixlore.dev>
References: <49366@nixpkgs.nixlore.dev> <49366.patch.7ceda4b39a78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49366#discussion_r530451180
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/disnix/default.nix b/pkgs/tools/package-management/disnix/default.nix
> @@ -18,7 +18,7 @@ stdenv.mkDerivation {
>    meta = {

tiny nit: this and the dydisnix meta attrsets would be cleaner with `with stdenv.lib;` like you've done in libnixxml, but it shouldn't block merging this.
