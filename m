From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebar3: 3.4.3 -> 3.6.1
Date: Sat, 14 Jul 2018 16:31:23 +0000
Message-ID: <43430.rc202519409@nixpkgs.nixlore.dev>
In-Reply-To: <43430.patch.74ca35bd819e@nixpkgs.nixlore.dev>
References: <43430@nixpkgs.nixlore.dev> <43430.patch.74ca35bd819e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43430#discussion_r202519409
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/erlang/hex2nix/default.nix b/pkgs/development/tools/erlang/hex2nix/default.nix
> @@ -30,6 +30,20 @@ buildRebar3 rec {
>  
>      enableDebugInfo = true;
>  
> +    # hex2nix does not specify version constraints, in which case

Maybe it's better to submit these changes directly to `hex2nix` repo? It seems like the right thing to do.
