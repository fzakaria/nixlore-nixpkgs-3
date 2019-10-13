From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Increase the system user id range
Date: Sun, 13 Oct 2019 12:41:56 +0000
Message-ID: <65698.rc334276550@nixpkgs.nixlore.dev>
In-Reply-To: <65698.rc334259376@nixpkgs.nixlore.dev>
References: <65698@nixpkgs.nixlore.dev> <65698.rc334259376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65698#discussion_r334276550
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
> @@ -6,17 +6,18 @@ with lib;
>  
>  let
>  
> +  # Note that these id ranges are duplicated in update-users-groups.pl

Yeah that's a good idea, will do
