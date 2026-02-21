From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kraft-invoicing: init at 2.1.0
Date: Sat, 21 Feb 2026 07:25:14 +0000
Message-ID: <492567.rc2835939797@nixpkgs.nixlore.dev>
In-Reply-To: <492567@nixpkgs.nixlore.dev>
References: <492567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492567#discussion_r2835939797
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260221072514.lyEI1vKPZ4LzO6zweExNZ0CSMbx4t62HbYDWhK9Q2j4@z>

> diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
> @@ -80,6 +80,7 @@ let
>          klevernotes = self.callPackage ./misc/klevernotes { };
>          ktextaddons = self.callPackage ./misc/ktextaddons { };
>          kup = self.callPackage ./misc/kup { };
> +        kraft = self.callPackage ./misc/kraft { };

Please try to keep things sorted alphabetically.
