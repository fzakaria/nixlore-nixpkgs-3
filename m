From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildbot: 0.9.0.post1 -> 0.9.3
Date: Fri, 03 Feb 2017 17:54:48 +0000
Message-ID: <22297.rc99387903@nixpkgs.nixlore.dev>
In-Reply-To: <22297.rc99370713@nixpkgs.nixlore.dev>
References: <22297@nixpkgs.nixlore.dev> <22297.rc99370713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22297#discussion_r99387903
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/buildbot/plugins.nix b/pkgs/development/tools/build-managers/buildbot/plugins.nix
> @@ -26,14 +26,14 @@ in {
> [...]
> -    version = "0.9.0.post1";
> +    version = "0.9.3";
>  
>      # NOTE: wheel is used due to buildbot circular dependency
>      format = "wheel";
>  
>      src = fetchurl {
> -      url = "https://pypi.python.org/packages/02/d0/fc56ee27a09498638a47dcc5637ee5412ab7a67bfb4b3ff47e041f3d7b66/${name}-py2-none-any.whl";

looks like same error with `buildbot-www`

> curl: (22) The requested URL returned error: 404 
> error: cannot download buildbot-www-0.9.3-py2.py3-none-any.whl from any mirror
> builder for ‘/nix/store/k9pxvisj91gkydfhkhypw4czyzvxfhw4-buildbot-www-0.9.3-py2.py3-none-any.whl.drv’ failed with exit code 1
