From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shelldap: init at 1.4.0
Date: Wed, 06 Mar 2019 20:32:43 +0000
Message-ID: <56933.rc263122722@nixpkgs.nixlore.dev>
In-Reply-To: <56933.rc262762271@nixpkgs.nixlore.dev>
References: <56933@nixpkgs.nixlore.dev> <56933.rc262762271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56933#discussion_r263122722
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5416,6 +5416,8 @@ in
>  
>    sharutils = callPackage ../tools/archivers/sharutils { };
>  
> +  shelldap = perlPackages.Shelldap;

I found `tools/misc/ldapvi`, guess it's still better.
