From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sequeler: init at 0.5.3
Date: Sat, 24 Feb 2018 19:45:42 +0000
Message-ID: <35472.rc170430538@nixpkgs.nixlore.dev>
In-Reply-To: <35472.rc170424236@nixpkgs.nixlore.dev>
References: <35472@nixpkgs.nixlore.dev> <35472.rc170424236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35472#discussion_r170430538
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20701,6 +20701,11 @@ with pkgs;
>  
>    iterm2 = callPackage ../applications/misc/iterm2 {};
>  
> +  sequeler = callPackage ../applications/misc/sequeler {
> +    libgee = libgee_0_8;

Fixed.
