From: "sgraf812" <sgraf812@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alttab: init at 1.4.0
Date: Fri, 10 May 2019 08:57:42 +0000
Message-ID: <61228.rc282801837@nixpkgs.nixlore.dev>
In-Reply-To: <61228.rc282797960@nixpkgs.nixlore.dev>
References: <61228@nixpkgs.nixlore.dev> <61228.rc282797960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61228#discussion_r282801837
X-GitHub-Login: sgraf812
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -645,6 +645,8 @@ in
>  
>    altermime = callPackage ../tools/networking/altermime {};
>  
> +  alttab = callPackage ../tools/X11/alttab { };

I assumed the file was ordered alphabetically... With some exceptions anyway
