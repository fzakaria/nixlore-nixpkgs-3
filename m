From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] loadwatch: init at 1.1
Date: Fri, 08 Jun 2018 15:02:43 +0000
Message-ID: <41674.rc194086722@nixpkgs.nixlore.dev>
In-Reply-To: <41674.patch.e7af719b9687@nixpkgs.nixlore.dev>
References: <41674@nixpkgs.nixlore.dev> <41674.patch.e7af719b9687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41674#discussion_r194086722
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/loadwatch/default.nix b/pkgs/tools/system/loadwatch/default.nix
> @@ -0,0 +1,19 @@
> +{ stdenv, fetchurl, ... }:
> +
> +stdenv.mkDerivation {
> +  name = "loadwatch-1.1";
> +  src = fetchurl {
> +    url = "mirror://debian/pool/main/l/loadwatch/loadwatch_1.0+1.1alpha1.orig.tar.gz";

Is there no upstream url for loadwatch?
