From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-language-server: fix python2.7 build
Date: Tue, 02 Jul 2019 23:09:33 +0000
Message-ID: <64060.rc299719871@nixpkgs.nixlore.dev>
In-Reply-To: <64060.rc299226729@nixpkgs.nixlore.dev>
References: <64060@nixpkgs.nixlore.dev> <64060.rc299226729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64060#discussion_r299719871
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-language-server/default.nix b/pkgs/development/python-modules/python-language-server/default.nix
> @@ -13,7 +13,7 @@
>  , pylint ? null
>  , rope ? null
>  , yapf ? null
> -}:
> +, }:

Guess not, because i was able to build it. Although there's a fair number of languages which allow extraneous comma's.
