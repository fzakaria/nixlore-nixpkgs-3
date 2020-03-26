From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.argcomplete: 1.10.3 -> 1.11.1
Date: Thu, 26 Mar 2020 11:41:49 +0000
Message-ID: <83413.rc398507152@nixpkgs.nixlore.dev>
In-Reply-To: <83413.patch.41e1594f460e@nixpkgs.nixlore.dev>
References: <83413@nixpkgs.nixlore.dev> <83413.patch.41e1594f460e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83413#discussion_r398507152
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/argcomplete/default.nix b/pkgs/development/python-modules/argcomplete/default.nix
> @@ -1,25 +1,37 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "argcomplete" ];
>  
>    meta = with lib; {
>      description = "Bash tab completion for argparse";
> -    homepage = https://argcomplete.readthedocs.io;
> +    homepage = "https://argcomplete.readthedocs.io";

Apparently, this website just notifies that documentation moved to https://kislyuk.github.io/argcomplete/

The `homepage` should probably be adopted accordingly.
