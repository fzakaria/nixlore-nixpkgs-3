From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] abi-compliance-checker: init at 2.3
Date: Thu, 27 Sep 2018 03:52:28 +0000
Message-ID: <47408.rc220786811@nixpkgs.nixlore.dev>
In-Reply-To: <47408.rc220719153@nixpkgs.nixlore.dev>
References: <47408@nixpkgs.nixlore.dev> <47408.rc220719153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47408#discussion_r220786811
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7924,6 +7924,8 @@ with pkgs;
>  
>    abi-dumper = callPackage ../development/tools/misc/abi-dumper { };
>  
> +  abi-compliance-checker = callPackage ../development/tools/misc/abi-compliance-checker { };

Ah thanks for the catch; not sure how I missed that (I'm usually very OCD about sorting).
