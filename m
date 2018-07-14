From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebar3: 3.4.3 -> 3.6.1
Date: Sat, 14 Jul 2018 16:56:24 +0000
Message-ID: <43430.rc202520047@nixpkgs.nixlore.dev>
In-Reply-To: <43430.rc202519409@nixpkgs.nixlore.dev>
References: <43430@nixpkgs.nixlore.dev> <43430.rc202519409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43430#discussion_r202520047
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/erlang/hex2nix/default.nix b/pkgs/development/tools/erlang/hex2nix/default.nix
> @@ -30,6 +30,20 @@ buildRebar3 rec {
>  
>      enableDebugInfo = true;
>  
> +    # hex2nix does not specify version constraints, in which case

Cursory test of hex2nix compiled with JSX 2.8.0 shows that it still works. The changelog for JSX contains nothing that looks relevant between 2.8.0 and 2.8.2.
