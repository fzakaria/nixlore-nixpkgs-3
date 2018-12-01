From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roon-server: init 100500363
Date: Sat, 01 Dec 2018 07:07:37 +0000
Message-ID: <51308.rc238055124@nixpkgs.nixlore.dev>
In-Reply-To: <51308.patch.ed65077d3b9c@nixpkgs.nixlore.dev>
References: <51308@nixpkgs.nixlore.dev> <51308.patch.ed65077d3b9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51308#discussion_r238055124
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13807,6 +13807,8 @@ with pkgs;
>      boost = boost159;
>    };
>  
> +  roon = callPackage ../servers/roon { };

Should this be called `roon-server` to be in line with the nixos module, or is it fine to leave it at `roon`?
