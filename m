From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caddy2: init at 2.0.0-beta10
Date: Mon, 02 Dec 2019 22:27:13 +0000
Message-ID: <74843.rc352892565@nixpkgs.nixlore.dev>
In-Reply-To: <74843@nixpkgs.nixlore.dev>
References: <74843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74843#discussion_r352892565
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/caddy/default.nix b/pkgs/servers/caddy/default.nix
> @@ -26,11 +23,4 @@ buildGoModule rec {
> [...]
> -  meta = with stdenv.lib; {
> -    homepage = "https://caddyserver.com";
> -    description = "Fast, cross-platform HTTP/2 web server with automatic HTTPS";
> -    license = licenses.asl20;
> -    maintainers = with maintainers; [ rushmorem fpletz zimbatm filalex77 ];
> -  };
> -}
> +})

same goes for the meta information. In fact, meta information might actually be different.
