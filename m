From: "raquelgb" <raquelgb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] turtl-server: init at 2018-11-05
Date: Fri, 16 Nov 2018 15:00:12 +0000
Message-ID: <50409.rc234234986@nixpkgs.nixlore.dev>
In-Reply-To: <50409.rc234045301@nixpkgs.nixlore.dev>
References: <50409@nixpkgs.nixlore.dev> <50409.rc234045301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50409#discussion_r234234986
X-GitHub-Login: raquelgb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/turtl-server/default.nix b/pkgs/servers/turtl-server/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  fetchFromGitHub,
> +  makeWrapper,
> +  pkgs ? import <nixpkgs> {
> +    inherit system;
> +  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs-8_x"}:
> +
> +let
> +  nodePackages = import ./node.nix {

Done! @Mic92 please check again.
Thanks for your help! It looks much simpler now.
