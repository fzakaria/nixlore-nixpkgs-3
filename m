From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] theme-obsidian2: 2.8 -> 2.9
Date: Mon, 26 Aug 2019 13:23:54 +0000
Message-ID: <67501.rc317600585@nixpkgs.nixlore.dev>
In-Reply-To: <67501.patch.9752bddc9108@nixpkgs.nixlore.dev>
References: <67501@nixpkgs.nixlore.dev> <67501.patch.9752bddc9108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67501#discussion_r317600585
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17108,6 +17108,8 @@ in
>      gtk = res.gtk2;
>    };
>  
> +  theme-obsidian2 = callPackage ../data/themes/obsidian2 { };

Any reason for the move?
