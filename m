From: "dshatz" <dshatz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kraft-invoicing: init at 2.1.0
Date: Sat, 21 Feb 2026 12:49:26 +0000
Message-ID: <492567.rc2836156547@nixpkgs.nixlore.dev>
In-Reply-To: <492567.rc2835939797@nixpkgs.nixlore.dev>
References: <492567@nixpkgs.nixlore.dev> <492567.rc2835939797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492567#discussion_r2836156547
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260221124926.h3fkOQ-5fn3cGMcxpeBIZaU0qiO5iIHnXfdO8gVH4i0@z>

> diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
> @@ -80,6 +80,7 @@ let
>          klevernotes = self.callPackage ./misc/klevernotes { };
>          ktextaddons = self.callPackage ./misc/ktextaddons { };
>          kup = self.callPackage ./misc/kup { };
> +        kraft = self.callPackage ./misc/kraft { };

Sorted, because why not
