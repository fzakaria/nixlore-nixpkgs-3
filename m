From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rftg: init at 0.9.4
Date: Tue, 08 Aug 2017 06:52:15 +0000
Message-ID: <28031.rc131833282@nixpkgs.nixlore.dev>
In-Reply-To: <28031.patch.f6aa2df33555@nixpkgs.nixlore.dev>
References: <28031@nixpkgs.nixlore.dev> <28031.patch.f6aa2df33555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28031#discussion_r131833282
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rftg/default.nix b/pkgs/games/rftg/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  };
> +
> +  buildInputs = [ gtk2.dev pkgconfig ];
> +
> +  meta = {
> +    homepage = http://keldon.net/rftg/;
> +    description = "Implementation of the card game Race for the Galaxy, including an AI";
> +    license = stdenv.lib.licenses.gplv2;

should be `stdenv.lib.licenses.gpl2`
