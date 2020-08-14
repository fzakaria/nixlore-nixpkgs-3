From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bind: allow zone declaration in nix expression
Date: Fri, 14 Aug 2020 18:38:43 +0000
Message-ID: <87973.rc470801236@nixpkgs.nixlore.dev>
In-Reply-To: <87973.rc426188065@nixpkgs.nixlore.dev>
References: <87973@nixpkgs.nixlore.dev> <87973.rc426188065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87973#discussion_r470801236
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
> @@ -103,15 +265,15 @@ in
>        };
>  
>        listenOn = mkOption {
> -        default = ["any"];

fixed with #95050 , will rebase once #95050 was merged.
