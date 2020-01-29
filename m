From: "arnarg" <arnarg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] operator-sdk: init at 0.18.2
Date: Wed, 29 Jan 2020 16:26:20 +0000
Message-ID: <78451.rc372488624@nixpkgs.nixlore.dev>
In-Reply-To: <78451.rc372478748@nixpkgs.nixlore.dev>
References: <78451@nixpkgs.nixlore.dev> <78451.rc372478748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78451#discussion_r372488624
X-GitHub-Login: arnarg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/operator-sdk/default.nix b/pkgs/development/tools/operator-sdk/default.nix
> @@ -0,0 +1,33 @@
> +{ buildGoModule, go, lib, fetchFromGitHub, makeWrapper, ... }:
> +
> +buildGoModule rec {
> +  name = "operator-sdk";

I'm curious, what's the difference between `pname` and `name`?
