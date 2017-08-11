From: "rybern" <rybern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moon-buggy: init at 1.0.51
Date: Fri, 11 Aug 2017 19:57:11 +0000
Message-ID: <28165.rc132771977@nixpkgs.nixlore.dev>
In-Reply-To: <28165.rc132731223@nixpkgs.nixlore.dev>
References: <28165@nixpkgs.nixlore.dev> <28165.rc132731223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28165#discussion_r132771977
X-GitHub-Login: rybern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/moon-buggy/default.nix b/pkgs/games/moon-buggy/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    inherit (s) url sha256;
> +  };
> +
> +  meta = {
> +    inherit (s) version;
> +    description = ''A simple character graphics game where you drive some kind of car across the moon's surface'';
> +    license = stdenv.lib.licenses.gpl2;
> +    maintainers = [];

Sure - I was wondering about this. Do I just add myself to lib/maintainers.nix and reference it in the list here?
