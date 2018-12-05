From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensans-ttf: change source to salsa, rename to open-sans
Date: Wed, 05 Dec 2018 18:59:16 +0000
Message-ID: <51529.rc239194804@nixpkgs.nixlore.dev>
In-Reply-To: <51529.rc239151918@nixpkgs.nixlore.dev>
References: <51529@nixpkgs.nixlore.dev> <51529.rc239151918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51529#discussion_r239194804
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

Didn't see that there. I could also just download the fonts from their website also.
