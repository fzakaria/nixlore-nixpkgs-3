From: "milibopp" <milibopp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jugglinglab: init at 1.2
Date: Fri, 15 May 2020 13:16:19 +0000
Message-ID: <87875.rc425793912@nixpkgs.nixlore.dev>
In-Reply-To: <87875.patch.b94e8cc448e1@nixpkgs.nixlore.dev>
References: <87875@nixpkgs.nixlore.dev> <87875.patch.b94e8cc448e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87875#discussion_r425793912
X-GitHub-Login: milibopp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7204,6 +7204,8 @@ in
>  
>    umlet = callPackage ../tools/misc/umlet { };
>  
> +  jugglinglab = callPackage ../tools/misc/jugglinglab { };

For consistency, please sort this alphabetically.
