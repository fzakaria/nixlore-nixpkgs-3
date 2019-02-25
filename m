From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: generate autocompletions from man pages
Date: Mon, 25 Feb 2019 15:37:04 +0000
Message-ID: <52464.rc259881082@nixpkgs.nixlore.dev>
In-Reply-To: <52464.rc259822543@nixpkgs.nixlore.dev>
References: <52464@nixpkgs.nixlore.dev> <52464.rc259822543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52464#discussion_r259881082
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -29,6 +29,15 @@ in
>          type = types.bool;
>        };
>  
> +      package = mkOption {

Thanks for the pointer, removed.
