From: "jonafato" <jonafato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: 2.2.4 -> 2.3.0
Date: Wed, 28 Feb 2018 19:01:06 +0000
Message-ID: <36133.rc171350145@nixpkgs.nixlore.dev>
In-Reply-To: <36133.patch.6ee7d2bcb251@nixpkgs.nixlore.dev>
References: <36133@nixpkgs.nixlore.dev> <36133.patch.6ee7d2bcb251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36133#discussion_r171350145
X-GitHub-Login: jonafato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepassx/community.nix b/pkgs/applications/misc/keepassx/community.nix
> @@ -1,23 +1,33 @@
> [...]
>      owner = "keepassxreboot";
>      repo = "keepassxc";
>      rev = "${version}";
> -    sha256 = "0q913v2ka6p7jr7c4w9fq8aqh5v6nxqgcv9h7zllk5p0amsf8d80";
> +    sha256 = "1zch1qbqgphhp2p2kvjlah8s337162m69yf4y00kcnfb3539ii5f";
>    };
>  
> -  patches = [ ./cmake.patch ./darwin.patch ];

The `cmake.patch` file should be removed if it's no longer needed.
