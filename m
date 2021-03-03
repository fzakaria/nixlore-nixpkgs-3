From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update noweb (and icon-lang)
Date: Wed, 03 Mar 2021 19:17:35 +0000
Message-ID: <53734.rc586710245@nixpkgs.nixlore.dev>
In-Reply-To: <53734.rc311746377@nixpkgs.nixlore.dev>
References: <53734@nixpkgs.nixlore.dev> <53734.rc311746377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53734#discussion_r586710245
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/literate-programming/noweb/default.nix b/pkgs/development/tools/literate-programming/noweb/default.nix
> @@ -1,29 +1,74 @@
> [...]
> +    description = "A simple, extensible literate-programming tool";
> +    homepage = https://www.cs.tufts.edu/~nr/noweb;
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ yurrriq ];
> +    platforms = with platforms; linux ++ darwin;
>    };
> -}
> +}; in noweb // { passthru.pkgs = [ noweb.tex ]; }

> Awesome! Thanks so much for all this feedback. I'll definitely add that pattern to my repertoire.

Finally true :smile:
