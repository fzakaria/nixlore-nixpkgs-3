From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patchbay, patchwork: init with appimage-run
Date: Wed, 02 Jan 2019 14:17:09 +0000
Message-ID: <53156.rc244746272@nixpkgs.nixlore.dev>
In-Reply-To: <53156.rc244649350@nixpkgs.nixlore.dev>
References: <53156@nixpkgs.nixlore.dev> <53156.rc244649350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53156#discussion_r244746272
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4774,6 +4774,10 @@ in
>  
>    patchage = callPackage ../applications/audio/patchage { };
>  
> +  patchbay = callPackage ../applications/networking/ssb/patchbay { };
> +
> +  patchwork = callPackage ../applications/networking/ssb/patchwork { };

Ok, renamed to `ssb-patchwork` in that file
