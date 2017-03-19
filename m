From: "neeasade" <neeasade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meh: init at 0.3
Date: Sun, 19 Mar 2017 00:07:46 +0000
Message-ID: <24027.rc106794421@nixpkgs.nixlore.dev>
In-Reply-To: <24027.rc106794319@nixpkgs.nixlore.dev>
References: <24027@nixpkgs.nixlore.dev> <24027.rc106794319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24027#discussion_r106794421
X-GitHub-Login: neeasade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/meh/default.nix b/pkgs/applications/graphics/meh/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  buildInputs = [ libXext libX11 libjpeg libpng giflib ];
> +
> +  meta = {
> +    description = "A minimal image viewer using raw XLib";
> +    homepage = http://www.johnhawthorn.com/meh/;
> +    license = stdenv.lib.licenses.mit;
> +    platforms = with stdenv.lib.platforms; unix;

confirming -- if only linus appropriate edit is?:
`    platforms = with stdenv.lib.platforms; linux;`
