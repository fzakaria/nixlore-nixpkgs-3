From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pylint: 2.2.3 -> 2.3.1
Date: Sun, 19 May 2019 01:44:15 +0000
Message-ID: <61648.rc285361182@nixpkgs.nixlore.dev>
In-Reply-To: <61648.rc285351938@nixpkgs.nixlore.dev>
References: <61648@nixpkgs.nixlore.dev> <61648.rc285351938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61648#discussion_r285361182
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astroid/default.nix b/pkgs/development/python-modules/astroid/default.nix
> @@ -5,19 +5,18 @@
> [...]
> -    sha256 = "08hz675knh4294bancdapql392fmbjyimhbyrmfkz1ka7l035c1m";
> +    sha256 = "1x5c8fiqa18frwwfdsw41lpqsyff3w4lxvjx9d5ccs4zfkhy2q35";
>    };
>  
>    # From astroid/__pkginfo__.py
> -  propagatedBuildInputs = [ lazy-object-proxy six wrapt ]
> -    ++ lib.optional (pythonOlder "3.5") typing
> -    ++ lib.optional (pythonOlder "3.7" && !isPyPy) typed-ast;

Forced pushed update, should be fixed now.
