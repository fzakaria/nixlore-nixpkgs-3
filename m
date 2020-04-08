From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cherrytree: 0.39.0 -> 0.39.2
Date: Wed, 08 Apr 2020 07:38:56 +0000
Message-ID: <84398.rc405318814@nixpkgs.nixlore.dev>
In-Reply-To: <84398.patch.3e03c1bbb19e@nixpkgs.nixlore.dev>
References: <84398@nixpkgs.nixlore.dev> <84398.patch.3e03c1bbb19e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84398#discussion_r405318814
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cherrytree/default.nix b/pkgs/applications/misc/cherrytree/default.nix
> @@ -20,17 +20,16 @@ pythonPackages.buildPythonApplication rec {
> [...]
> +      useful to store any piece of information, from tables and links to
> +      pictures and even entire documents. All those little bits of information
> +      you have scattered around your hard drive can be conveniently placed into
> +      a Cherrytree document where you can easily find it.
>      '';
>      homepage = "http://www.giuspen.com/cherrytree";
>      license = licenses.gpl3;
> -    maintainers = with maintainers; [ AndersonTorres ];

Are you sure you want to remove yourself from this list? while you are still maintaining it ;) (i'm also wondering why)
