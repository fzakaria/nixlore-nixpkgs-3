From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aria2p: init at 0.7.0
Date: Fri, 24 Jan 2020 10:14:44 +0000
Message-ID: <77981.rc370559701@nixpkgs.nixlore.dev>
In-Reply-To: <77981.rc370543933@nixpkgs.nixlore.dev>
References: <77981@nixpkgs.nixlore.dev> <77981.rc370543933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77981#discussion_r370559701
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -187,6 +187,8 @@ in {
>  
>    argon2_cffi = callPackage ../development/python-modules/argon2_cffi { };
>  
> +  aria2p = callPackage ../development/python-modules/aria2p { inherit (pkgs) aria2; };

Done, thanks.
