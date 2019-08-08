From: "virusdave" <virusdave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison-ucm: init at 1.0.M1c alpha
Date: Thu, 08 Aug 2019 10:09:49 +0000
Message-ID: <66249.rc311957869@nixpkgs.nixlore.dev>
In-Reply-To: <66249.rc311841626@nixpkgs.nixlore.dev>
References: <66249@nixpkgs.nixlore.dev> <66249.rc311841626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66249#discussion_r311957869
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/unison/default.nix b/pkgs/development/compilers/unison/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Modern, statically-typed, purely functional, next-generation programming language, currently in development";
> +    homepage = http://unisonweb.org/posts/;
> +
> +    license = licenses.bsd3;
> +    maintainers = maintainers.virusdave;

Done!
