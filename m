From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blsd: init at unstable-2017-07-27
Date: Sat, 16 Dec 2017 23:14:23 +0000
Message-ID: <32569.rc157353748@nixpkgs.nixlore.dev>
In-Reply-To: <32569.patch.72c5514202d1@nixpkgs.nixlore.dev>
References: <32569@nixpkgs.nixlore.dev> <32569.patch.72c5514202d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32569#discussion_r157353748
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/blsd/default.nix b/pkgs/tools/misc/blsd/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  nativeBuildInputs = [ pkgconfig libgit2 ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/junegunn/blsd;
> +    description = "List directories in breadth-first order";
> +    license = licenses.mit;
> +    platforms = platforms.unix;
> +  };

Please list maintainers.
