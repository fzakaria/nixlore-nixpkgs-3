From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.purescript-psa: init at 0.7.3
Date: Mon, 02 Dec 2019 23:55:12 +0000
Message-ID: <74727.rc352922179@nixpkgs.nixlore.dev>
In-Reply-To: <74727.rc352273826@nixpkgs.nixlore.dev>
References: <74727@nixpkgs.nixlore.dev> <74727.rc352273826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74727#discussion_r352922179
X-GitHub-Login: cdepillabout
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

Yeah, I guess the real question is, is this a problem in `node2nix` (and should be reported upstream), or is this a problem in the `generate.sh` script (and a new issue opened here on the nixpkgs repo).
