From: "changlinli" <changlinli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ls4: init at 1.0
Date: Wed, 31 Jul 2019 18:32:34 +0000
Message-ID: <65619.rc309370844@nixpkgs.nixlore.dev>
In-Reply-To: <65619.rc309113338@nixpkgs.nixlore.dev>
References: <65619@nixpkgs.nixlore.dev> <65619.rc309113338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65619#discussion_r309370844
X-GitHub-Login: changlinli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/ls4/default.nix b/pkgs/applications/science/logic/ls4/default.nix
> @@ -0,0 +1,38 @@
> +{ zlib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  name = "ls4-${version}";

Done.
