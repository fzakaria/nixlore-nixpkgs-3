From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodePackages.dat :init at 13.13.1
Date: Tue, 17 Dec 2019 21:54:19 +0000
Message-ID: <75832.rc359049273@nixpkgs.nixlore.dev>
In-Reply-To: <75832.patch.7335a65f4e16@nixpkgs.nixlore.dev>
References: <75832@nixpkgs.nixlore.dev> <75832.patch.7335a65f4e16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75832#discussion_r359049273
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/composition-v13.nix b/pkgs/development/node-packages/composition-v13.nix
> @@ -2,7 +2,7 @@
> 
>  {pkgs ? import <nixpkgs> {
>      inherit system;
> -  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs-13_x"}:
> +  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs-8_x"}:

This looks wrong
