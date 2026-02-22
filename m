From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kraft-invoicing: init at 2.1.0
Date: Sun, 22 Feb 2026 08:11:29 +0000
Message-ID: <492567.rc2837346407@nixpkgs.nixlore.dev>
In-Reply-To: <492567.rc2835939797@nixpkgs.nixlore.dev>
References: <492567@nixpkgs.nixlore.dev> <492567.rc2835939797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492567#discussion_r2837346407
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260222081129.sq-JjvrxUudFyOD87oI6RS1YK27CGDmqWewrSr7TYDA@z>

> diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
> @@ -80,6 +80,7 @@ let
>          klevernotes = self.callPackage ./misc/klevernotes { };
>          ktextaddons = self.callPackage ./misc/ktextaddons { };
>          kup = self.callPackage ./misc/kup { };
> +        kraft = self.callPackage ./misc/kraft { };

Thank you @dshatz !
