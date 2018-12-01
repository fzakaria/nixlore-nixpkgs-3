From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roon-server: init 100500363
Date: Sat, 01 Dec 2018 22:42:01 +0000
Message-ID: <51308.rc238078912@nixpkgs.nixlore.dev>
In-Reply-To: <51308.rc238055124@nixpkgs.nixlore.dev>
References: <51308@nixpkgs.nixlore.dev> <51308.rc238055124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51308#discussion_r238078912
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

I'll update it to be `roon-server`, because "roon" would be the UI instead of the server.
