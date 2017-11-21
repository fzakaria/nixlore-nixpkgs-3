From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.autoflake: init at 1.0
Date: Tue, 21 Nov 2017 10:20:41 +0000
Message-ID: <31879.rc152231267@nixpkgs.nixlore.dev>
In-Reply-To: <31879.patch.be0962d92f30@nixpkgs.nixlore.dev>
References: <31879@nixpkgs.nixlore.dev> <31879.patch.be0962d92f30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31879#discussion_r152231267
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -661,6 +661,8 @@ in {
>      };
>    };
>  
> +  autoflake = callPackage ../development/python-modules/autoflake { };
> +
>    autopep8 = callPackage ../development/python-modules/autopep8 { };

`autopep8` might be also a candidate... but this does not need to be done in this pr.
