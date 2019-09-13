From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giv: removed
Date: Fri, 13 Sep 2019 15:59:30 +0000
Message-ID: <68676.rc324260397@nixpkgs.nixlore.dev>
In-Reply-To: <68676.patch.55a636055c10@nixpkgs.nixlore.dev>
References: <68676@nixpkgs.nixlore.dev> <68676.patch.55a636055c10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68676#discussion_r324260397
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18432,8 +18432,6 @@ in
>  
>    inherit (gnome3) gitg;
>  
> -  giv = callPackage ../applications/graphics/giv { };

cc @viric
