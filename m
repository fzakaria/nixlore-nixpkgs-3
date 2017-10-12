From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kmsxx and pykms: init at 2017-10-03
Date: Thu, 12 Oct 2017 08:55:47 +0000
Message-ID: <30167.rc144229546@nixpkgs.nixlore.dev>
In-Reply-To: <30167.rc144226703@nixpkgs.nixlore.dev>
References: <30167@nixpkgs.nixlore.dev> <30167.rc144226703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30167#discussion_r144229546
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15595,6 +15595,8 @@ in {
>    pika-pool = callPackage ../development/python-modules/pika-pool { };
>    platformio = callPackage ../development/python-modules/platformio { };
>  
> +  pykms = callPackage ../development/libraries/kmsxx { };

@peterhoeg ?
$ grep -Ir pykms | grep -v .git
pkgs/top-level/python-packages.nix:  pykms = callPackage ../development/libraries/kmsxx { };
