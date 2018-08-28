From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonefl: 1.20.0 -> 1.21.0
Date: Tue, 28 Aug 2018 22:30:56 +0000
Message-ID: <45668.rc213493376@nixpkgs.nixlore.dev>
In-Reply-To: <45668.patch.4f82d135f7e5@nixpkgs.nixlore.dev>
References: <45668@nixpkgs.nixlore.dev> <45668.patch.4f82d135f7e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45668#discussion_r213493376
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15646,35 +15646,7 @@ EOF
> [...]
> -      description = "Python bindings for EFL and Elementary";
> -      homepage = http://enlightenment.org/;
> -      platforms = platforms.linux;
> -      license = licenses.gpl3;
> -      maintainers = with maintainers; [ matejc tstrobel ftrvxmtrx ];
> -    };
> -  };
> +  pythonefl = callPackage ../development/python-modules/python-efl { };

You forgot to add the file itself.
