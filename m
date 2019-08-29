From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotestsum: Init at 0.3.5
Date: Thu, 29 Aug 2019 11:23:12 +0000
Message-ID: <67618.rc319016708@nixpkgs.nixlore.dev>
In-Reply-To: <67618.rc318700893@nixpkgs.nixlore.dev>
References: <67618@nixpkgs.nixlore.dev> <67618.rc318700893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67618#discussion_r319016708
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gotestsum/default.nix b/pkgs/development/tools/gotestsum/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, fetchFromGitHub, buildGoModule }:
> +
> +buildGoModule rec {
> +  name = "gotestsum-${version}";

:+1:  - TIL, thanks!
