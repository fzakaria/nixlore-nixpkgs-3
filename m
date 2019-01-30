From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.coconut init at 1.4.0
Date: Wed, 30 Jan 2019 16:51:47 +0000
Message-ID: <54952.rc252343735@nixpkgs.nixlore.dev>
In-Reply-To: <54952.patch.5e7dae619083@nixpkgs.nixlore.dev>
References: <54952@nixpkgs.nixlore.dev> <54952.patch.5e7dae619083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54952#discussion_r252343735
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1259,6 +1261,9 @@ in {
>  
>    pretend = callPackage ../development/python-modules/pretend { };
>  
> +  prompt-toolkit = callPackage ../development/python-modules/prompt-toolkit {};

Already exists as `prompt_toolkit`.
