From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keras: 1.0.3 -> 1.1.1
Date: Wed, 30 Nov 2016 08:33:49 +0000
Message-ID: <20798.rc90187601@nixpkgs.nixlore.dev>
In-Reply-To: <20798.rc90123257@nixpkgs.nixlore.dev>
References: <20798@nixpkgs.nixlore.dev> <20798.rc90123257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20798#discussion_r90187601
X-GitHub-Login: FRidh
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

Within `python-packages.nix` we also aim to stick to the exact name upstream uses - which is Theano with a capital T.
