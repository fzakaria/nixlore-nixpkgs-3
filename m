From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gitstatus: init at 20190506
Date: Thu, 09 May 2019 18:29:38 +0000
Message-ID: <61116.rc282610444@nixpkgs.nixlore.dev>
In-Reply-To: <61116.rc281899995@nixpkgs.nixlore.dev>
References: <61116@nixpkgs.nixlore.dev> <61116.rc281899995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61116#discussion_r282610444
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/default.nix b/pkgs/applications/version-management/git-and-tools/default.nix
> @@ -127,6 +127,8 @@ let
>  
>    gitflow = callPackage ./gitflow { };
>  
> +  gitflow = callPackage ./gitstatus { };

fixed
