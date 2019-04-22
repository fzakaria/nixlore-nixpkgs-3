From: "roosemberth" <roosemberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libguestfs-with-appliance: Add package for libguesfs containing libguestfs appliances
Date: Mon, 22 Apr 2019 14:28:32 +0000
Message-ID: <60024.rc277307018@nixpkgs.nixlore.dev>
In-Reply-To: <60024.patch.ecb90aedecbd@nixpkgs.nixlore.dev>
References: <60024@nixpkgs.nixlore.dev> <60024.patch.ecb90aedecbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60024#discussion_r277307018
X-GitHub-Login: roosemberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11248,6 +11248,7 @@ in
>  
>    libguestfs-appliance = callPackage ../development/libraries/libguestfs/appliance.nix {};
>    libguestfs = callPackage ../development/libraries/libguestfs { };
> +  libguestfs-with-appliance = callPackage ../development/libraries/libguestfs { appliance = libguestfs-appliance; };

Done ^^
