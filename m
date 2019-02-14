From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: add lifx component dependencies
Date: Thu, 14 Feb 2019 19:11:36 +0000
Message-ID: <55658.rc256971874@nixpkgs.nixlore.dev>
In-Reply-To: <55658.rc256596053@nixpkgs.nixlore.dev>
References: <55658@nixpkgs.nixlore.dev> <55658.rc256596053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55658#discussion_r256971874
X-GitHub-Login: netixx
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

sorry my editor did this automatically when I saved the file (whitespace).
