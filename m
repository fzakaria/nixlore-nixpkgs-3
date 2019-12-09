From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fplll: 5.2.1 -> 5.3.0, python.pkgs.fpylll: 0.4.1dev -> 0.5.0dev
Date: Mon, 09 Dec 2019 07:21:32 +0000
Message-ID: <74372.rc355292781@nixpkgs.nixlore.dev>
In-Reply-To: <74372.rc355203755@nixpkgs.nixlore.dev>
References: <74372@nixpkgs.nixlore.dev> <74372.rc355203755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74372#discussion_r355292781
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fpylll/default.nix b/pkgs/development/python-modules/fpylll/default.nix
> @@ -14,13 +14,14 @@
>  
>  buildPythonPackage rec {
>    pname = "fpylll";
> -  version = "0.4.1dev";
> +  version = "0.5.0dev";
>  
> +  # src = lib.cleanSource /home/timo/repos/fpylll;

No, I just used that to bisect the issue. Didn't mean to commit it. Good catch!
