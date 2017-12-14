From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nuke openstack (again)
Date: Thu, 14 Dec 2017 15:03:54 +0000
Message-ID: <32637.rc156967047@nixpkgs.nixlore.dev>
In-Reply-To: <32637.rc156941003@nixpkgs.nixlore.dev>
References: <32637@nixpkgs.nixlore.dev> <32637.rc156941003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32637#discussion_r156967047
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -12747,840 +12600,162 @@ in {
>      };
>    };
>  
> -  oslosphinx = buildPythonPackage rec {
> -    name = "oslosphinx-3.3.1";
> +  rfc3986 = callPackage ../development/python-modules/rfc3986 { };
> +
> +   cachetools_1 = callPackage ../development/python-modules/cachetools/1.nix {};

weird, i fix this commit.

EDIT: i think the github preview fucked this part up. Diff looks ok in `git` cli
