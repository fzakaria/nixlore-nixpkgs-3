From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] homely: init at 0.15.3
Date: Mon, 22 Oct 2018 21:01:14 +0000
Message-ID: <48837.rc227136895@nixpkgs.nixlore.dev>
In-Reply-To: <48837.patch.46dc76b60b2c@nixpkgs.nixlore.dev>
References: <48837@nixpkgs.nixlore.dev> <48837.patch.46dc76b60b2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48837#discussion_r227136895
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22724,4 +22724,6 @@ with pkgs;
>    };
>  
>    tsung = callPackage ../applications/networking/tsung {};
> +
> +  homely = callPackage ../applications/misc/homely {};

We generally try to keep this file somewhat sorted within sections.
