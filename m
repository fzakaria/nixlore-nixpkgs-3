From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gscrabble: init at unstable-2019-03-11
Date: Mon, 06 Aug 2018 20:54:40 +0000
Message-ID: <44505.rc208026315@nixpkgs.nixlore.dev>
In-Reply-To: <44505.rc207748391@nixpkgs.nixlore.dev>
References: <44505@nixpkgs.nixlore.dev> <44505.rc207748391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44505#discussion_r208026315
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gscrabble/default.nix b/pkgs/games/gscrabble/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  makeWrapperArgs = "--prefix PYTHONPATH : $out/share/GScrabble/modules";
> +
> +  meta = with stdenv.lib; {
> +    description = "A crossword puzzle game";
> +    homepage = https://github.com/RaaH/gscrabble/;
> +    license = licenses.gpl2;
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.ciil ];

I think it is most likely that the README just has not been updated and Adwaita will be good enough. Try opening an issue asking about it in the gscrobble repo.
