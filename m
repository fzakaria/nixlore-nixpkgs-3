From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mailutils: 2.2 -> 3.2
Date: Sun, 23 Jul 2017 20:14:32 +0000
Message-ID: <27580.rc128928486@nixpkgs.nixlore.dev>
In-Reply-To: <27580.patch.f1a2b227c966@nixpkgs.nixlore.dev>
References: <27580@nixpkgs.nixlore.dev> <27580.patch.f1a2b227c966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27580#discussion_r128928486
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mailutils/default.nix b/pkgs/tools/networking/mailutils/default.nix
> @@ -29,7 +29,8 @@ stdenv.mkDerivation rec {
>    patches = [
>      (fetchpatch {
>        url = "http://git.gnu.org.ua/cgit/mailutils.git/patch/?id=afbb33cf9ff750e93a9a4c1f51a3b62d584f056e";
> -      sha256 = "1w72ymxlkqj2y3gqd2r27g79hxw7xa6j790shsg9i5jhhz3vknjx";
> +      sha256 = "0yzkfx3j1zkkb43fhchjqphw4xznbclj39bjzjggv32gppy6d1db";

Sorry I only compared commit hash.
