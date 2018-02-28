From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chkcrontab: init at 1.7
Date: Wed, 28 Feb 2018 11:09:50 +0000
Message-ID: <35347.rc171211416@nixpkgs.nixlore.dev>
In-Reply-To: <35347.patch.8ed04b9348d5@nixpkgs.nixlore.dev>
References: <35347@nixpkgs.nixlore.dev> <35347.patch.8ed04b9348d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35347#discussion_r171211416
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1531,6 +1531,8 @@ with pkgs;
>  
>    checkinstall = callPackage ../tools/package-management/checkinstall { };
>  
> +  chkcrontab = callPackage ../tools/chkcrontab { };

Please move to tools/admin sor something like that
