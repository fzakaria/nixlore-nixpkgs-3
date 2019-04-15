From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thelounge: init at 3.0.1
Date: Mon, 15 Apr 2019 17:41:13 +0000
Message-ID: <51947.rc275471110@nixpkgs.nixlore.dev>
In-Reply-To: <51947.patch.a37b32bc8fcb@nixpkgs.nixlore.dev>
References: <51947@nixpkgs.nixlore.dev> <51947.patch.a37b32bc8fcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51947#discussion_r275471110
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5859,6 +5859,8 @@ in
>  
>    theharvester = callPackage ../tools/security/theharvester { };
>  
> +  inherit(nodePackages) thelounge;

Nitpick: The conventional style is to have a space between `inherit` and `(..`
