From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] Reworking test infrastructure
Date: Mon, 26 Sep 2016 10:02:50 +0000
Message-ID: <18142.rc80443582@nixpkgs.nixlore.dev>
In-Reply-To: <18142.patch.ce4e31e6dc6b@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev> <18142.patch.ce4e31e6dc6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142#discussion_r80443582
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
> @@ -190,5 +190,9 @@ in {
>  
>    };
>  
> +  meta.tests = {
> +    "gnome3" = ./tests/gnome3.nix;

Here the quotation is also not needed...
