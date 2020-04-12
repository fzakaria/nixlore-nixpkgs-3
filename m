From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bioconductor packages: 3.8 -> 3.10
Date: Sun, 12 Apr 2020 11:51:16 +0000
Message-ID: <82979.rc407187259@nixpkgs.nixlore.dev>
In-Reply-To: <82979.patch.99744cdce591@nixpkgs.nixlore.dev>
References: <82979@nixpkgs.nixlore.dev> <82979.patch.99744cdce591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82979#discussion_r407187259
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bwidget/default.nix b/pkgs/development/libraries/bwidget/default.nix
> @@ -6,7 +6,8 @@ stdenv.mkDerivation rec {
>  
>    src = fetchurl {
>      url = "mirror://sourceforge/tcllib/bwidget-${version}.tar.gz";
> -    sha256 = "0knlnpmwam74v0qa1h9gg4f32vzzz7ays2wbslflf51ilg7nw6jk";
> +    #sha256 = "0knlnpmwam74v0qa1h9gg4f32vzzz7ays2wbslflf51ilg7nw6jk";

Any good reason to keep the old hash around?
