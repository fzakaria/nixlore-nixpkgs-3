From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] BundlerEnv, now with groups and paths
Date: Mon, 29 May 2017 12:18:27 +0000
Message-ID: <25980.rc118924891@nixpkgs.nixlore.dev>
In-Reply-To: <25980.patch.998d011e426c@nixpkgs.nixlore.dev>
References: <25980@nixpkgs.nixlore.dev> <25980.patch.998d011e426c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25980#discussion_r118924891
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/bundler-env/basic.nix b/pkgs/development/ruby-modules/bundler-env/basic.nix
> @@ -0,0 +1,140 @@
> +{ stdenv, runCommand, ruby, lib
> +, defaultGemConfig, buildRubyGem, buildEnv
> +, makeWrapper
> +, bundler
> +}@defs:
> +
> +{

it would be helpful to describe the responsibilities of the function since it's so complicated
