From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r8125: init at 9.003.02
Date: Thu, 05 Mar 2020 19:48:58 +0000
Message-ID: <81835.rc388524655@nixpkgs.nixlore.dev>
In-Reply-To: <81835.patch.cedb58102ee2@nixpkgs.nixlore.dev>
References: <81835@nixpkgs.nixlore.dev> <81835.patch.cedb58102ee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81835#discussion_r388524655
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16678,6 +16678,8 @@ in
>  
>      r8168 = callPackage ../os-specific/linux/r8168 { };
>  
> +    r8125 = callPackage ../os-specific/linux/r8125 { };

this should be ordered before `r8168`
