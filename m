From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sly: init at 0.3
Date: Sun, 03 Feb 2019 14:21:49 +0000
Message-ID: <55093.rc253304074@nixpkgs.nixlore.dev>
In-Reply-To: <55093.rc253282312@nixpkgs.nixlore.dev>
References: <55093@nixpkgs.nixlore.dev> <55093.rc253282312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55093#discussion_r253304074
X-GitHub-Login: costrouc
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

Good catch it is the bsd3. Fixed.
