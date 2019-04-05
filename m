From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] migrate: init at 3.7.2
Date: Fri, 05 Apr 2019 06:58:37 +0000
Message-ID: <58931.rc272463517@nixpkgs.nixlore.dev>
In-Reply-To: <58931.rc272255442@nixpkgs.nixlore.dev>
References: <58931@nixpkgs.nixlore.dev> <58931.rc272255442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58931#discussion_r272463517
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/migrate/default.nix b/pkgs/applications/science/biology/migrate/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  version = "3.7.2";
> +  pname = "migrate";
> +
> +  src = fetchurl {
> +    url = "https://peterbeerli.com/migrate-html5/download_version3/${pname}-${version}.src.tar.gz";
> +    sha256 = "0mb8b0jrjb83bp2f6if2gdwz5f0nbysc1vchn5bfa4jhxfgscr53";

Weird...
https://peterbeerli.com/migrate-html5/download_version3/
```
 migrate-3.7.2.src.tar.gz        01-Apr-2019 07:07   25M
```
It is actually 1p2364ffjc56i82snzvjpy6pkf6wvqwvlvlqxliscx2c303fxs8v
