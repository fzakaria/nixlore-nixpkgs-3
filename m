From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pazi: init at 0.2.0
Date: Sat, 27 Apr 2019 05:13:39 +0000
Message-ID: <60303.rc279143612@nixpkgs.nixlore.dev>
In-Reply-To: <60303.rc279143140@nixpkgs.nixlore.dev>
References: <60303@nixpkgs.nixlore.dev> <60303.rc279143140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60303#discussion_r279143612
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3941,6 +3941,7 @@ in
>    lolcat = callPackage ../tools/misc/lolcat { };
>  
>    lsd = callPackage ../tools/misc/lsd { };
> +  pazi = callPackage ../tools/misc/pazi { };

Done. Well I also moved it at the right place (I think) to keep it sorted.
