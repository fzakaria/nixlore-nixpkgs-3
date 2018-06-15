From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ycmd: 2017-11-05 -> 2018-06-14
Date: Fri, 15 Jun 2018 22:58:13 +0000
Message-ID: <42080.rc195879904@nixpkgs.nixlore.dev>
In-Reply-To: <42080.patch.04e4733b8cff@nixpkgs.nixlore.dev>
References: <42080@nixpkgs.nixlore.dev> <42080.patch.04e4733b8cff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42080#discussion_r195879904
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ycmd/default.nix b/pkgs/development/tools/misc/ycmd/default.nix
> @@ -7,12 +7,12 @@
> [...]
> -  version = "2017-11-05";
> +  version = "2018-06-14";
>  
>    src = fetchgit {
> -    url = "git://github.com/Valloric/ycmd.git";
> -    rev = "0ca16e7ba3a9078b697befdce64104e61829aa3b";
> -    sha256 = "0bs94iv521ac2n53n3k8mw3s6v0hi3hhxhjsr0ips3n99al8wndi";
> +    url = "https://github.com/Valloric/ycmd.git";

Thank you for swapping to HTTPS!  A lot of corporate networks and firewalls block SSH and FTP traffic from third party sites, but let HTTPS through; I was going to submit a PR to swap the url for `ycmd` but as always the wonderful Nix community is one step ahead :+1:
