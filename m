From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godef: 1.0.0 -> 1.1.1
Date: Sun, 17 Feb 2019 13:08:14 +0000
Message-ID: <55651.rc257503250@nixpkgs.nixlore.dev>
In-Reply-To: <55651.rc257487052@nixpkgs.nixlore.dev>
References: <55651@nixpkgs.nixlore.dev> <55651.rc257487052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55651#discussion_r257503250
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godef/default.nix b/pkgs/development/tools/godef/default.nix
> @@ -2,16 +2,16 @@
> [...]
> +  version = "1.1.1";
> +  rev = "v${version}";
>  
>    goPackagePath = "github.com/rogpeppe/godef";
> -  excludedPackages = "go/printer/testdata";
> +  subPackages = [ "." ];
>  
>    src = fetchgit {

https://github.com/NixOS/nixpkgs/pull/55429#discussion_r255055128 maybe?
