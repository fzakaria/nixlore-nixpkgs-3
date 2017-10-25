From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] gutenberg: init at v0.2.1
Date: Wed, 25 Oct 2017 08:17:29 +0000
Message-ID: <30737.rc146783420@nixpkgs.nixlore.dev>
In-Reply-To: <30737.patch.c599665e2228@nixpkgs.nixlore.dev>
References: <30737@nixpkgs.nixlore.dev> <30737.patch.c599665e2228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30737#discussion_r146783420
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gutenberg/default.nix b/pkgs/applications/misc/gutenberg/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  buildInputs = [ cmake ];
> +
> +  meta = with stdenv.lib; {
> +    description = "An opinionated static site generator with everything built-in";
> +    homepage = https://www.getgutenberg.io/;
> +    license = licenses.mit;
> +    platforms = platforms.all;

No maintainer?
