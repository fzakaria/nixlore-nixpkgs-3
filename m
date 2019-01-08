From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Tue, 08 Jan 2019 11:35:28 +0000
Message-ID: <53599.rc245964601@nixpkgs.nixlore.dev>
In-Reply-To: <53599.patch.53b996a62a4d@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev> <53599.patch.53b996a62a4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#discussion_r245964601
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/poetry/default.nix b/pkgs/development/python-modules/poetry/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +, pathlib2
> +, virtualenv
> +, functools32
> +}:
> +
> +let
> +  cleo6 = cleo.overrideAttrs (oldAttrs: rec {
> +  version = "0.6.8";

please indent properly here. Unfortunately I don't know of a proper autofixing tool for Nix CS, so we have to fix this manually :(
