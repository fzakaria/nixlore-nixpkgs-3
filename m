From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neocomp: init at 2019-03-12
Date: Fri, 22 Mar 2019 14:55:39 +0000
Message-ID: <58037.rc268204669@nixpkgs.nixlore.dev>
In-Reply-To: <58037.rc267976033@nixpkgs.nixlore.dev>
References: <58037@nixpkgs.nixlore.dev> <58037.rc267976033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58037#discussion_r268204669
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18568,6 +18568,8 @@ in
>  
>    natron = callPackage ../applications/video/natron { };
>  
> +  NeoComp = callPackage ../applications/window-managers/NeoComp { };

Also re-squashed the commits to adhere to `CONTRIBUTING.md`.
