From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bind: allow zone declaration in nix expression
Date: Sat, 16 May 2020 20:25:45 +0000
Message-ID: <87973.rc426188065@nixpkgs.nixlore.dev>
In-Reply-To: <87973.patch.e6048fe7ddf6@nixpkgs.nixlore.dev>
References: <87973@nixpkgs.nixlore.dev> <87973.patch.e6048fe7ddf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87973#discussion_r426188065
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
> @@ -103,15 +265,15 @@ in
>        };
>  
>        listenOn = mkOption {
> -        default = ["any"];

Please don't mix cosmetic changes into the same PR with actual code changes as this makes the diffs uncessarily long and hard to review.
