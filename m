From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nethack: nethack-x11 package created
Date: Fri, 29 Jun 2018 16:28:24 +0000
Message-ID: <42766.rc199214362@nixpkgs.nixlore.dev>
In-Reply-To: <42766.rc199174793@nixpkgs.nixlore.dev>
References: <42766@nixpkgs.nixlore.dev> <42766.rc199174793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42766#discussion_r199214362
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19568,6 +19568,10 @@ with pkgs;
>  
>    nethack = callPackage ../games/nethack { };
>  
> +  nethack-x11 = nethack.override {

I don't know how correct my approach is, but I used the **crawlTiles** and **crawl** packages as a sample. Everything is done exactly the same way there.

What would you suggest to do in this case? Basically, I could make a separate nix expression for the x11 version and maintain it separately.
