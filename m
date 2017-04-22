From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Cross lib foundation
Date: Sat, 22 Apr 2017 07:20:34 +0000
Message-ID: <25099.rc112804568@nixpkgs.nixlore.dev>
In-Reply-To: <25099.rc112788923@nixpkgs.nixlore.dev>
References: <25099@nixpkgs.nixlore.dev> <25099.rc112788923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25099#discussion_r112804568
X-GitHub-Login: Ericson2314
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

Thanks
