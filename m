From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sly: init at 0.3
Date: Sat, 02 Feb 2019 23:53:43 +0000
Message-ID: <55093.rc253282334@nixpkgs.nixlore.dev>
In-Reply-To: <55093.patch.93f02e6a01a6@nixpkgs.nixlore.dev>
References: <55093@nixpkgs.nixlore.dev> <55093.patch.93f02e6a01a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55093#discussion_r253282334
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sly/default.nix b/pkgs/development/python-modules/sly/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    inherit pname version;
> +    sha256 = "be6a3825b042a9e1b6f5730fc747e6d983c917f0f002d798d0b9f86ca5c05ad9";
> +  };
> +
> +  checkInputs = [ pytest ];
> +
> +  meta = with lib; {
> +    description = "Sly Lex Yacc";

```suggestion
    description = "An implementation of lex and yacc for Python 3";
```
