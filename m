From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bind: allow zone declaration in nix expression
Date: Mon, 17 May 2021 20:26:59 +0000
Message-ID: <87973.rc633846688@nixpkgs.nixlore.dev>
In-Reply-To: <87973.rc426188065@nixpkgs.nixlore.dev>
References: <87973@nixpkgs.nixlore.dev> <87973.rc426188065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87973#discussion_r633846688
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

 #95050 was merged, i rebased on the current master, however due to this PR being stuck for a year the diff is now slightly messier than before (due to upstream changes)
