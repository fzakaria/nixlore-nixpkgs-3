From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] abi-compliance-checker: init at 2.3
Date: Wed, 26 Sep 2018 20:51:33 +0000
Message-ID: <47408.rc220719153@nixpkgs.nixlore.dev>
In-Reply-To: <47408.patch.8d42787c61e1@nixpkgs.nixlore.dev>
References: <47408@nixpkgs.nixlore.dev> <47408.patch.8d42787c61e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47408#discussion_r220719153
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7924,6 +7924,8 @@ with pkgs;
>  
>    abi-dumper = callPackage ../development/tools/misc/abi-dumper { };
>  
> +  abi-compliance-checker = callPackage ../development/tools/misc/abi-compliance-checker { };

Could you put this before `abi-dumper` to keep them sorted?
