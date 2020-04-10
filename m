From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hydra-check: init at 1.1.1
Date: Fri, 10 Apr 2020 18:25:47 +0000
Message-ID: <84917.rc406883546@nixpkgs.nixlore.dev>
In-Reply-To: <84917.patch.b02211cdc398@nixpkgs.nixlore.dev>
References: <84917@nixpkgs.nixlore.dev> <84917.patch.b02211cdc398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84917#discussion_r406883546
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hydra-check/default.nix b/pkgs/development/python-modules/hydra-check/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, fetchFromGitHub
> +, docopt
> +, requests
> +, beautifulsoup4
> +, black
> +, mypy
> +, flake8
> +}:

```suggestion
}:

```
