From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencore-amr init at 0.1.5
Date: Tue, 08 Aug 2017 07:30:34 +0000
Message-ID: <28034.rc131839311@nixpkgs.nixlore.dev>
In-Reply-To: <28034.patch.c74d0d460f30@nixpkgs.nixlore.dev>
References: <28034@nixpkgs.nixlore.dev> <28034.patch.c74d0d460f30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28034#discussion_r131839311
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libopencore/default.nix b/pkgs/development/libraries/libopencore/default.nix
> @@ -0,0 +1,16 @@
> [...]
> +stdenv.mkDerivation {
> +  name = "opencore-amr";
> +  src = fetchurl {
> +    url = https://vorboss.dl.sourceforge.net/project/opencore-amr/opencore-amr/opencore-amr-0.1.5.tar.gz;
> +    sha256 = "0hfk9khz3by0119h3jdwgdfd7jgkdbzxnmh1wssvylgnsnwnq01c";
> +  };
> +  meta = {
> +    homepage = https://opencore-amr.sourceforge.io/;

Nitpick: Newlines are appreciated between `};` and `meta`.
