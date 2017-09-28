From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpl: init at 1.5.6
Date: Thu, 28 Sep 2017 12:09:45 +0000
Message-ID: <29894.rc141599349@nixpkgs.nixlore.dev>
In-Reply-To: <29894.rc141584553@nixpkgs.nixlore.dev>
References: <29894@nixpkgs.nixlore.dev> <29894.rc141584553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29894#discussion_r141599349
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -19269,6 +19269,8 @@ in {
>      };
>    };
>  
> +  rpl = callPackage ../tools/text/rpl {};

it's a python program but not a library ? still going to all-packages.nix ?
