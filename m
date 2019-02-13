From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: add lifx component dependencies
Date: Wed, 13 Feb 2019 21:27:47 +0000
Message-ID: <55658.rc256596053@nixpkgs.nixlore.dev>
In-Reply-To: <55658.patch.9b02f5ec4e91@nixpkgs.nixlore.dev>
References: <55658@nixpkgs.nixlore.dev> <55658.patch.9b02f5ec4e91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55658#discussion_r256596053
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -299,7 +303,7 @@ in {
>    cdecimal = callPackage ../development/python-modules/cdecimal { };
>  
>    cfn-flip = callPackage ../development/python-modules/cfn-flip { };
> - 
> +

please don't change random lines
