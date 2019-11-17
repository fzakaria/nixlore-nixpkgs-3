From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blugon: init at 1.11.4
Date: Sun, 17 Nov 2019 13:38:48 +0000
Message-ID: <73476.rc347137108@nixpkgs.nixlore.dev>
In-Reply-To: <73476.patch.08d2820fcc4b@nixpkgs.nixlore.dev>
References: <73476@nixpkgs.nixlore.dev> <73476.patch.08d2820fcc4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73476#discussion_r347137108
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blugon/default.nix b/pkgs/applications/misc/blugon/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    longDescription = ''
> +      blugon is a simple and fast Blue Light Filter, that is highly configurable and provides a command line interface.
> +      The program can be run just once or as a daemon (manually or via systemd).
> +      There are several different backends available.
> +      blugon calculates the screen color from your local time and configuration.
> +    '';
> +    license = licenses.asl20;
> +    homepage = https://github.com/jumper149/blugon;

Looks like [RFC45](https://github.com/NixOS/rfcs/pull/45) is finally getting approved.
```suggestion
    homepage = "https://github.com/jumper149/blugon";
```
