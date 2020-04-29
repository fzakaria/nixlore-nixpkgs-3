From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: make python an optional dependency
Date: Wed, 29 Apr 2020 21:17:19 +0000
Message-ID: <86316.rc417617435@nixpkgs.nixlore.dev>
In-Reply-To: <86316.rc417509666@nixpkgs.nixlore.dev>
References: <86316@nixpkgs.nixlore.dev> <86316.rc417509666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86316#discussion_r417617435
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -13,9 +13,11 @@
>  , pcre2
>  , gettext
>  , ncurses
> -, python3
>  , cmake
>  
> +, usePython ? true # used for autocompletion generation from manpages and browser config editing
> +, python3 ? null

I concur. I'll do some more brainstorming, and see if I can't come up with any better solutions in the meantime. Thanks for the information/bikeshedding :)
