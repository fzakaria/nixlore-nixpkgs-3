From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.supervise_api: 0.4.0 -> 0.5.3
Date: Fri, 04 May 2018 19:48:58 +0000
Message-ID: <39931.rc186197586@nixpkgs.nixlore.dev>
In-Reply-To: <39931.patch.62855fc04a46@nixpkgs.nixlore.dev>
References: <39931@nixpkgs.nixlore.dev> <39931.patch.62855fc04a46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39931#discussion_r186197586
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supervise_api/default.nix b/pkgs/development/python-modules/supervise_api/default.nix
> @@ -4,27 +4,25 @@
>  , supervise
>  , isPy3k
>  , whichcraft
> +, linuxfd

One final thing: this seems to not be used.
