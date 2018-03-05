From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkchecker: 9.3 -> 9.3.1
Date: Mon, 05 Mar 2018 14:46:50 +0000
Message-ID: <36228.rc172209321@nixpkgs.nixlore.dev>
In-Reply-To: <36228.patch.93752a8eebfe@nixpkgs.nixlore.dev>
References: <36228@nixpkgs.nixlore.dev> <36228.patch.93752a8eebfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36228#discussion_r172209321
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/linkchecker/default.nix b/pkgs/tools/networking/linkchecker/default.nix
> @@ -35,7 +62,7 @@ python2Packages.buildPythonApplication rec {
>  
>    meta = {
>      description = "Check websites for broken links";
> -    homepage = https://wummel.github.io/linkchecker/;
> +    homepage = https://linkcheck.github.io/linkchecker/;
>      license = lib.licenses.gpl2;
>      maintainers = with lib.maintainers; [ peterhoeg ];

Do you want to become a maintainer?
