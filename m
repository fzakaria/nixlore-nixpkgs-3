From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xygrib: init at 1.2.6.1
Date: Sun, 21 Jul 2019 18:24:19 +0000
Message-ID: <65085.rc305630135@nixpkgs.nixlore.dev>
In-Reply-To: <65085.patch.78eac95d233a@nixpkgs.nixlore.dev>
References: <65085@nixpkgs.nixlore.dev> <65085.patch.78eac95d233a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65085#discussion_r305630135
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24413,4 +24413,5 @@ in
>  
>    kube3d =  callPackage ../applications/networking/cluster/kube3d {};
>  
> +  xygrib = callPackage ../applications/misc/xygrib/default.nix {};

Please don't just append it to the bottom. Yes the file is very long and messy but we try to have some structure. Check out the first few lines of this file ;) (Your category is `### APPLICATIONS`)
