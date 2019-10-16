From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vit 2.0.0
Date: Wed, 16 Oct 2019 16:59:20 +0000
Message-ID: <71197.rc335595495@nixpkgs.nixlore.dev>
In-Reply-To: <71197.rc335576982@nixpkgs.nixlore.dev>
References: <71197@nixpkgs.nixlore.dev> <71197.rc335576982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71197#discussion_r335595495
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5465,6 +5467,8 @@ in {
>  
>    virtualenvwrapper = callPackage ../development/python-modules/virtualenvwrapper { };
>  
> +  vit = callPackage ../development/python-modules/vit { };

[Though it sounds like it may a goal for the future](https://github.com/scottkosty/vit/blob/2.x/DEVELOPMENT.md#roadmap), I doubt there's any point now and can just move it all into `misc/vit` instead.
