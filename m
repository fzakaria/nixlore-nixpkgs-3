From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rssguard: init at 3.4.0
Date: Tue, 06 Jun 2017 02:20:55 +0000
Message-ID: <26408.rc120252529@nixpkgs.nixlore.dev>
In-Reply-To: <26408.patch.85aa14fa373c@nixpkgs.nixlore.dev>
References: <26408@nixpkgs.nixlore.dev> <26408.patch.85aa14fa373c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26408#discussion_r120252529
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15162,6 +15162,9 @@ with pkgs;
>  
>    polybar = callPackage ../applications/misc/polybar { };
>  
> +  rssguard = libsForQt5.callPackage ../applications/networking/feedreaders/rssguard { };
> +  #rssguard = libsForQt5.callPackage ../applications/networking/newsreaders/rssguard { };

Please remove this leftover comment. :)
