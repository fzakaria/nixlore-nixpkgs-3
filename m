From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hactool: init at 1.3.3
Date: Sun, 03 May 2020 11:28:19 +0000
Message-ID: <84494.rc419089512@nixpkgs.nixlore.dev>
In-Reply-To: <84494.rc419074052@nixpkgs.nixlore.dev>
References: <84494@nixpkgs.nixlore.dev> <84494.rc419074052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84494#discussion_r419089512
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20315,6 +20315,8 @@ in
>  
>    lbzip2 = callPackage ../tools/compression/lbzip2 { };
>  
> +  hactool = callPackage ../tools/compression/hactool { };
> +

Moved it :+1:
