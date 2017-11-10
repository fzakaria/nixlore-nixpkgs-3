From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotty: init at 0.4.0-RC1
Date: Fri, 10 Nov 2017 13:58:46 +0000
Message-ID: <31478.rc150240930@nixpkgs.nixlore.dev>
In-Reply-To: <31478.patch.e8c8163f336e@nixpkgs.nixlore.dev>
References: <31478@nixpkgs.nixlore.dev> <31478.patch.e8c8163f336e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31478#discussion_r150240930
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6253,6 +6253,7 @@ with pkgs;
>    scala_2_10 = callPackage ../development/compilers/scala/2.10.nix { };
>    scala_2_11 = callPackage ../development/compilers/scala/2.11.nix { };
>    scala_2_12 = callPackage ../development/compilers/scala { jre = jre8; };
> +  scala_dotty = callPackage ../development/compilers/scala/dotty.nix { jre = jre8;};

It's easier to find packages if derivation name and attribute name match. Maybe just `dotty`?
