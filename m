From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trilium: 0.40.7 -> 0.42.1
Date: Wed, 29 Apr 2020 07:45:32 +0000
Message-ID: <86192.rc417125725@nixpkgs.nixlore.dev>
In-Reply-To: <86192.rc416951217@nixpkgs.nixlore.dev>
References: <86192@nixpkgs.nixlore.dev> <86192.rc416951217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86192#discussion_r417125725
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7095,7 +7095,7 @@ in
>      trilium-desktop
>      trilium-server
>      ;
> -  trilium = trilium-desktop;
> +  trilium = lib.warn ''The 'trilium' package is deprecated. Use 'trilium-desktop' instead.''  trilium-desktop;

Done
