From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keras: 1.0.3 -> 1.1.1
Date: Tue, 29 Nov 2016 21:55:08 +0000
Message-ID: <20798.rc90123257@nixpkgs.nixlore.dev>
In-Reply-To: <20798.patch.b565cc2afa12@nixpkgs.nixlore.dev>
References: <20798@nixpkgs.nixlore.dev> <20798.patch.b565cc2afa12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20798#discussion_r90123257
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -23341,7 +23341,7 @@ in {
>      };
>    };
>  
> -  Theano = buildPythonPackage rec {
> +  theano = buildPythonPackage rec {

Changing bound names like this can be annoying, consider either not doing it or adding an alias.
