From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell docs: add info about hoogle's --local flag to section 9.5.2.3
Date: Sat, 30 Dec 2017 22:40:56 +0000
Message-ID: <33217.rc159130600@nixpkgs.nixlore.dev>
In-Reply-To: <33217@nixpkgs.nixlore.dev>
References: <33217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33217#discussion_r159130600
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/haskell.md b/doc/languages-frameworks/haskell.md
> @@ -339,8 +339,9 @@ hoogle server -p 8080
>  and navigate to http://localhost:8080/ for your own local
>  [Hoogle](https://www.haskell.org/hoogle/). Note, however, that Firefox and
>  possibly other browsers disallow navigation from `http:` to `file:` URIs for
> -security reasons, which might be quite an inconvenience. See [this
> -page](http://kb.mozillazine.org/Links_to_local_pages_do_not_work) for
> +security reasons, which might be quite an inconvenience. Since version 5 hoogle
> +server has a `--local` flag that solves the problem. For older versions see

Can you describe how it solves the problem (by serving the files,) so people know the implications up front?
