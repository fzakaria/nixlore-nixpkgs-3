From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chkcrontab: init at 1.7
Date: Sun, 04 Mar 2018 23:48:07 +0000
Message-ID: <35347.rc172070589@nixpkgs.nixlore.dev>
In-Reply-To: <35347.patch.8ed04b9348d5@nixpkgs.nixlore.dev>
References: <35347@nixpkgs.nixlore.dev> <35347.patch.8ed04b9348d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35347#discussion_r172070589
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -608,6 +608,8 @@ with pkgs;
>  
>    container-linux-config-transpiler = callPackage ../development/tools/container-linux-config-transpiler { };
>  
> +  chkcrontab = callPackage ../tools/chkcrontab { };

Please choose a subdir of tools/
