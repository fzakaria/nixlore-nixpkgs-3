From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frotz: init at 2.44
Date: Mon, 17 Oct 2016 07:25:04 +0000
Message-ID: <19595.rc83588101@nixpkgs.nixlore.dev>
In-Reply-To: <19595.rc83553246@nixpkgs.nixlore.dev>
References: <19595@nixpkgs.nixlore.dev> <19595.rc83553246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19595#discussion_r83588101
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/frotz/default.nix b/pkgs/games/frotz/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  buildInputs = [ ncurses ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = http://frotz.sourceforge.net/;
> +    description = "A z-machine interpreter for Infocom games and other interactive fiction.";
> +    platforms = stdenv.lib.platforms.unix;
> +    license = licenses.gpl2;

Sure, I don't mind.
