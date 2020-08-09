From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urserver: init at 3.6.0.745
Date: Sun, 09 Aug 2020 18:08:44 +0000
Message-ID: <87369.rc467612146@nixpkgs.nixlore.dev>
In-Reply-To: <87369.rc467559412@nixpkgs.nixlore.dev>
References: <87369@nixpkgs.nixlore.dev> <87369.rc467559412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87369#discussion_r467612146
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27286,4 +27286,6 @@ in
>    gpio-utils = callPackage ../os-specific/linux/kernel/gpio-utils.nix { };
>  
>    navidrome = callPackage ../servers/misc/navidrome {};
> +
> +  urserver = callPackage ../servers/urserver { };

Moved this line to the 'servers' section at the right position, and split up the commit.
