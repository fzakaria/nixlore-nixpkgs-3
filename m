From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] routinator: init at 0.4.0
Date: Sat, 01 Jun 2019 10:27:20 +0000
Message-ID: <62267.rc289600383@nixpkgs.nixlore.dev>
In-Reply-To: <62267.rc289587718@nixpkgs.nixlore.dev>
References: <62267@nixpkgs.nixlore.dev> <62267.rc289587718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62267#discussion_r289600383
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/routinator/default.nix b/pkgs/servers/routinator/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, fetchFromGitHub, rustPlatform }:
> +
> +rustPlatform.buildRustPackage rec {
> +  name = "routinator-${version}";

I have never packaged a rust application yet... I should really get around to doing so! Thanks :smile:
