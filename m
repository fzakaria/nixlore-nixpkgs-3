From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charliecloud: init at 0.2.2
Date: Thu, 01 Feb 2018 20:52:29 +0000
Message-ID: <34484.rc165483973@nixpkgs.nixlore.dev>
In-Reply-To: <34484.patch.32d644bd9d37@nixpkgs.nixlore.dev>
References: <34484@nixpkgs.nixlore.dev> <34484.patch.32d644bd9d37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34484#discussion_r165483973
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14479,6 +14479,8 @@ with pkgs;
>      amdappsdk = amdappsdk28;
>    };
>  
> +  charliecloud = callPackage ../applications/virtualization/charliecloud { };
> +

Too much spaces
