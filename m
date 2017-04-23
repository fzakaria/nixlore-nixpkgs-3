From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Cross lib foundation
Date: Sun, 23 Apr 2017 17:18:12 +0000
Message-ID: <25099.rc112839803@nixpkgs.nixlore.dev>
In-Reply-To: <25099.rc112813524@nixpkgs.nixlore.dev>
References: <25099@nixpkgs.nixlore.dev> <25099.rc112813524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25099#discussion_r112839803
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -77,6 +77,38 @@ rec {
> [...]
> +         f_n+1 = rnul;
> +       in
> +         f_0
> +
> +     New in 17.10 --- Until that release is cut, feel free to modify this
> +     function (and update its uses accordingly).
> +  */
> +  dfold = op: lnul: rnul: list:

Moved out of lib and into `booter.nix` for now.
