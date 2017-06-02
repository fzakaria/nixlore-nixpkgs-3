From: "polynomial" <polynomial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-ost: init at 1.0.36
Date: Fri, 02 Jun 2017 21:49:34 +0000
Message-ID: <26313.rc119958854@nixpkgs.nixlore.dev>
In-Reply-To: <26313.rc119955558@nixpkgs.nixlore.dev>
References: <26313@nixpkgs.nixlore.dev> <26313.rc119955558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26313#discussion_r119958854
X-GitHub-Login: polynomial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gh-ost/default.nix b/pkgs/tools/misc/gh-ost/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +        inherit sha256;
> +      };
> +
> +      meta = with stdenv.lib; {
> +        description = "Triggerless online schema migration solution for MySQL";
> +        homepage = https://github.com/github/gh-ost;
> +        license = licenses.mit;
> +        platforms = platforms.linux;

Sure, although I felt weird adding myself as a maintainer with such minimal work done! (: I am fine either way.
