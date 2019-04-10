From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dejsonlz4: init at 1.1
Date: Wed, 10 Apr 2019 03:09:38 +0000
Message-ID: <51373.rc273775405@nixpkgs.nixlore.dev>
In-Reply-To: <51373.patch.ac658b00290e@nixpkgs.nixlore.dev>
References: <51373@nixpkgs.nixlore.dev> <51373.patch.ac658b00290e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51373#discussion_r273775405
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/dejsonlz4/default.nix b/pkgs/tools/compression/dejsonlz4/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchFromGitHub }:
> +stdenv.mkDerivation rec {
> +    name = "${pname}-${version}";

This is no longer required
