From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alttab: init at 1.4.0
Date: Fri, 10 May 2019 08:46:03 +0000
Message-ID: <61228.rc282797960@nixpkgs.nixlore.dev>
In-Reply-To: <61228.patch.c63db92967c7@nixpkgs.nixlore.dev>
References: <61228@nixpkgs.nixlore.dev> <61228.patch.c63db92967c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61228#discussion_r282797960
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -645,6 +645,8 @@ in
>  
>    altermime = callPackage ../tools/networking/altermime {};
>  
> +  alttab = callPackage ../tools/X11/alttab { };

I feel this isn't the right place but the file is in such a mess I can't tell where the right place is
