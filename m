From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mint-lang: Init at 2018.05.27
Date: Wed, 30 May 2018 15:57:19 +0000
Message-ID: <41148.rc191825179@nixpkgs.nixlore.dev>
In-Reply-To: <41148.rc191817765@nixpkgs.nixlore.dev>
References: <41148@nixpkgs.nixlore.dev> <41148.rc191817765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41148#discussion_r191825179
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mint/crystal2nix.cr b/pkgs/development/compilers/mint/crystal2nix.cr
> @@ -0,0 +1,33 @@
> +require "yaml"

That's a good question, and eventually I want to make it a standalone tool, but until I package more Crystal applications, I think it can live here for a bit.
I can remove it if you don't want to have it here, just thought it makes the work for future packages a bit easier.
