From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: use fetchFromCodeberg
Date: Wed, 16 Dec 2026 12:28:23 +0000
Message-ID: <603169.rc4945806253@nixpkgs.nixlore.dev>
In-Reply-To: <603169.rc4945711628@nixpkgs.nixlore.dev>
References: <603169@nixpkgs.nixlore.dev> <603169.rc4945711628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603169#discussion_r4945806253
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-pages/package.nix b/pkgs/by-name/gi/git-pages/package.nix
> @@ -15,9 +15,9 @@ buildGoModule (finalAttrs: {
>    version = "0.10.2";
>    __structuredAttrs = true;
>  
> -  # fetchFromCodeberg tries to download tar.gz from codeberg and times out frequently

I am the maintainer of git-pages. Yes it works now.
