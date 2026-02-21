From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kraft-invoicing: init at 2.1.0
Date: Sat, 21 Feb 2026 12:12:02 +0000
Message-ID: <492567.rc2836132198@nixpkgs.nixlore.dev>
In-Reply-To: <492567.rc2835939797@nixpkgs.nixlore.dev>
References: <492567@nixpkgs.nixlore.dev> <492567.rc2835939797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492567#discussion_r2836132198
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260221121202._Krsxrkw98EEt1CXrVouZtA8SSeHDMbGd4_2aRN6_Vs@z>

> diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
> @@ -80,6 +80,7 @@ let
>          klevernotes = self.callPackage ./misc/klevernotes { };
>          ktextaddons = self.callPackage ./misc/ktextaddons { };
>          kup = self.callPackage ./misc/kup { };
> +        kraft = self.callPackage ./misc/kraft { };

This is why this is not a blocking comment, feel free to ignore it, I don't really care. However, I really wonder why when adding something in a sorted list one individual doesn't put it at the right place, then argue that it should be automatized. Really, I don't get it.
