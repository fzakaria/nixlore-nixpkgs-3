From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell docs: add info about hoogle's --local flag to section 9.5.2.3
Date: Sun, 31 Dec 2017 01:14:48 +0000
Message-ID: <33217.rc159132125@nixpkgs.nixlore.dev>
In-Reply-To: <33217.rc159132062@nixpkgs.nixlore.dev>
References: <33217@nixpkgs.nixlore.dev> <33217.rc159132062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33217#discussion_r159132125
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/haskell.md b/doc/languages-frameworks/haskell.md
> @@ -334,16 +334,30 @@ navigate there.
> [...]
>  and navigate to http://localhost:8080/ for your own local
> -[Hoogle](https://www.haskell.org/hoogle/). Note, however, that Firefox and
> -possibly other browsers disallow navigation from `http:` to `file:` URIs for
> -security reasons, which might be quite an inconvenience. Since version 5 hoogle
> -server has a `--local` flag that solves the problem. For older versions see
> +[Hoogle](https://www.haskell.org/hoogle/). The `--local` flag makes the hoogle
> +server serve files from your nix store over http, without the flag it will use
> +`file:\\` URIs. Note, however, that Firefox and possibly other browsers

I felt like the backslashes were starting to get outnumbered ; )
