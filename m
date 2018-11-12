From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use newer clj2nix which passes pkgs as an argument to deps.nix
Date: Mon, 12 Nov 2018 14:35:12 +0000
Message-ID: <50270.rc232679810@nixpkgs.nixlore.dev>
In-Reply-To: <50270.patch.e6ed52e8a0c4@nixpkgs.nixlore.dev>
References: <50270@nixpkgs.nixlore.dev> <50270.patch.e6ed52e8a0c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50270#discussion_r232679810
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojurescript/lumo/default.nix b/pkgs/development/interpreters/clojurescript/lumo/default.nix
> @@ -118,7 +118,7 @@ let # packageJSON=./package.json;
>      '';
>  
>  
> -    cljdeps   = import ./deps.nix;
> +    cljdeps   = import ./deps.nix pkgs;

Is this file automatically generated?
