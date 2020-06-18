From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] [WIP] plasma5: 5.17.5 -> 5.18.5
Date: Thu, 18 Jun 2020 10:17:10 +0000
Message-ID: <84542.rc442121848@nixpkgs.nixlore.dev>
In-Reply-To: <84542.rc441875614@nixpkgs.nixlore.dev>
References: <84542@nixpkgs.nixlore.dev> <84542.rc441875614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84542#discussion_r442121848
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20473,8 +20473,6 @@ in
>  
>    kdeconnect = libsForQt5.callPackage ../applications/misc/kdeconnect { };
>  
> -  kdecoration-viewer = libsForQt5.callPackage ../tools/misc/kdecoration-viewer { };

Thanks! I forgot to commit that line.
