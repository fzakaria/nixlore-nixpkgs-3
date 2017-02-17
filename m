From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] couchdb: add support for version 2.0.0
Date: Fri, 17 Feb 2017 19:48:29 +0000
Message-ID: <22897.rc101833907@nixpkgs.nixlore.dev>
In-Reply-To: <22897.patch.f40b96137844@nixpkgs.nixlore.dev>
References: <22897@nixpkgs.nixlore.dev> <22897.patch.f40b96137844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22897#discussion_r101833907
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10287,6 +10287,12 @@ with pkgs;
>      erlang = erlangR16;
>    };
>  
> +  couchdb2 = callPackage ../servers/http/couchdb/2.0.0.nix {
> +    spidermonkey = spidermonkey_185;
> +    python = python27;
> +    erlang = erlangR16;

This seems rather old, it only works with `R16`?
