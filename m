From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.thefuck: init at 3.18
Date: Tue, 13 Jun 2017 19:44:10 +0000
Message-ID: <26529.rc121778027@nixpkgs.nixlore.dev>
In-Reply-To: <26529@nixpkgs.nixlore.dev>
References: <26529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26529#discussion_r121778027
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -30374,6 +30374,31 @@ EOF
>      };
>    };
>  
> +  thefuck = buildPythonPackage rec {

As this is a regular program/tool, this shouldn't be in `pythonPackages`. Just pu it in `all-packages.nix` and for example `pkgs/tools/misc`. :)
