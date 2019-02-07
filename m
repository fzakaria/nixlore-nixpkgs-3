From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cfn-lip: init at 1.1.0
Date: Thu, 07 Feb 2019 14:26:02 +0000
Message-ID: <52944.rc254702431@nixpkgs.nixlore.dev>
In-Reply-To: <52944.rc254667035@nixpkgs.nixlore.dev>
References: <52944@nixpkgs.nixlore.dev> <52944.rc254667035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52944#discussion_r254702431
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -303,6 +303,8 @@ in {
>    cleo = callPackage ../development/python-modules/cleo { };
>  
>    clikit = callPackage ../development/python-modules/clikit { };
> +  
> +  cfn_flip = callPackage ../development/python-modules/cfn_flip { };

still wrong, as is the commit message
and I forgot to tell you to normalize attribute and filename to `cfn-flip`.
