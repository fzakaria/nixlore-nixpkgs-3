From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Eduvpn client: init at 1.0.1
Date: Fri, 02 Mar 2018 23:08:47 +0000
Message-ID: <36122.rc171986221@nixpkgs.nixlore.dev>
In-Reply-To: <36122.rc171956880@nixpkgs.nixlore.dev>
References: <36122@nixpkgs.nixlore.dev> <36122.rc171956880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36122#discussion_r171986221
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -997,6 +997,8 @@ with pkgs;
>  
>    edac-utils = callPackage ../os-specific/linux/edac-utils { };
>  
> +  eduvpn-client = callPackage ../applications/networking/python-eduvpn-client { };

So, you don't think the API will be useful in the future?
