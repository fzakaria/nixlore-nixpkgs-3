From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensans-ttf: change source to salsa, rename to open-sans
Date: Wed, 05 Dec 2018 19:16:47 +0000
Message-ID: <51529.rc239201030@nixpkgs.nixlore.dev>
In-Reply-To: <51529.rc239151918@nixpkgs.nixlore.dev>
References: <51529@nixpkgs.nixlore.dev> <51529.rc239151918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51529#discussion_r239201030
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/open-sans/default.nix b/pkgs/data/fonts/open-sans/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "Open Sans fonts";
> +    longDescription = ''
> +      Open Sans is a humanist sans serif typeface designed by Steve Matteson,
> +      Type Director of Ascender Corp.
> +    '';
> +    homepage = https://en.wikipedia.org/wiki/Open_Sans;

I realized that shortly also. Also don't know if this should be called `opensans` or `open-sans`.
I'm :+1: on the second one because it's easier to read.
