From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iosevka, iosevka-bin: 2.3.3 -> 3.2.2
Date: Sun, 24 May 2020 16:17:55 +0000
Message-ID: <88533.rc429652227@nixpkgs.nixlore.dev>
In-Reply-To: <88533.rc429626409@nixpkgs.nixlore.dev>
References: <88533@nixpkgs.nixlore.dev> <88533.rc429626409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88533#discussion_r429652227
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/package.json b/pkgs/data/fonts/iosevka/package.json
> @@ -1,26 +1,29 @@
>  {
>  	"name": "iosevka-build-deps",
> -	"version": "2.3.3",
> +	"version": "3.0.1",

I think I misunderstood the goal of this file. IIUC it's not there to be evaluated by NPM to build the package (upstream's `package.json` is used for that) - this is just here to know which packages need to be added to the `nodePackages` package set.

Sorry for the confusion, I think the addition I suggested is actually not needed.
