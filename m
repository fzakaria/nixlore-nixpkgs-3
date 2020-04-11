From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: pin to 12.x by default
Date: Sat, 11 Apr 2020 12:26:40 +0000
Message-ID: <79753.rc407057969@nixpkgs.nixlore.dev>
In-Reply-To: <79753.patch.a2ffd564681a@nixpkgs.nixlore.dev>
References: <79753@nixpkgs.nixlore.dev> <79753.patch.a2ffd564681a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79753#discussion_r407057969
X-GitHub-Login: raboof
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

This seems wrong?
