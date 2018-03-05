From: "tw-360vier" <tw-360vier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkchecker: 9.3 -> 9.3.1
Date: Mon, 05 Mar 2018 15:01:25 +0000
Message-ID: <36228.rc172214427@nixpkgs.nixlore.dev>
In-Reply-To: <36228.rc172209321@nixpkgs.nixlore.dev>
References: <36228@nixpkgs.nixlore.dev> <36228.rc172209321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36228#discussion_r172214427
X-GitHub-Login: tw-360vier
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

shure, i'll add myself when i update the pull request
