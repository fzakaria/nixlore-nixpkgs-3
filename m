From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-changelog-generator: init at v1.14.3
Date: Mon, 17 Dec 2018 09:55:52 +0000
Message-ID: <52176.rc242083437@nixpkgs.nixlore.dev>
In-Reply-To: <52176.rc242081028@nixpkgs.nixlore.dev>
References: <52176@nixpkgs.nixlore.dev> <52176.rc242081028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52176#discussion_r242083437
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/github-changelog-generator/default.nix b/pkgs/development/tools/github-changelog-generator/default.nix
> @@ -0,0 +1,18 @@
> +{ stdenv, lib, bundlerEnv, ruby}:
> +bundlerEnv rec {
> +  name = "github-changelog-generator-${version}";
> +  version = "v1.14.3";

removed since i switched to bundlerApp
