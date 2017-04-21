From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Cross lib foundation
Date: Fri, 21 Apr 2017 22:40:05 +0000
Message-ID: <25099.rc112788923@nixpkgs.nixlore.dev>
In-Reply-To: <25099@nixpkgs.nixlore.dev>
References: <25099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25099#discussion_r112788923
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -77,6 +77,38 @@ rec {
> [...]
> +         f_2   = op f_1    x_2  f_3;
> +         ...
> +         f_n   = op f_n-1  x_n  f_n+1;
> +         f_n+1 = rnul;
> +       in
> +         f_0
> +
> +     New in 17.10 --- Until that release is cut, feel free to modify this

Nitpick: I think it's 17.09 not 17.10
