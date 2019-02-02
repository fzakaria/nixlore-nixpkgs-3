From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sly: init at 0.3
Date: Sat, 02 Feb 2019 23:52:33 +0000
Message-ID: <55093.rc253282312@nixpkgs.nixlore.dev>
In-Reply-To: <55093.patch.93f02e6a01a6@nixpkgs.nixlore.dev>
References: <55093@nixpkgs.nixlore.dev> <55093.patch.93f02e6a01a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55093#discussion_r253282312
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sly/default.nix b/pkgs/development/python-modules/sly/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  checkInputs = [ pytest ];
> +
> +  meta = with lib; {
> +    description = "Sly Lex Yacc";
> +    homepage = https://github.com/dabeaz/sly;
> +    license = licenses.bsdOriginal;

https://github.com/dabeaz/sly/blob/master/LICENSE is not the 4-clause variant
