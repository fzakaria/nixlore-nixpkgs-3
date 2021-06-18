From: "malbarbo" <malbarbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scryer-prolog: init at 0.8.127
Date: Fri, 18 Jun 2021 15:45:41 +0000
Message-ID: <75395.rc654531542@nixpkgs.nixlore.dev>
In-Reply-To: <75395.rc559559180@nixpkgs.nixlore.dev>
References: <75395@nixpkgs.nixlore.dev> <75395.rc559559180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75395#discussion_r654531542
X-GitHub-Login: malbarbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/scryer-prolog/default.nix b/pkgs/development/compilers/scryer-prolog/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  buildInputs = [ gmp libmpc mpfr openssl ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A modern Prolog implementation written mostly in Rust.";
> +    homepage = "https://github.com/mthom/scryer-prolog";
> +    license = with licenses; [ bsd3 ];
> +    maintainers = with maintainers; [ malbarbo ];
> +    platforms = platforms.all;

Done.
