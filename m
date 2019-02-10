From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opl3bankeditor, opn2bankeditor: init
Date: Sun, 10 Feb 2019 16:10:20 +0000
Message-ID: <53662.rc255343819@nixpkgs.nixlore.dev>
In-Reply-To: <53662.patch.1cb728d4afa7@nixpkgs.nixlore.dev>
References: <53662@nixpkgs.nixlore.dev> <53662.patch.1cb728d4afa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53662#discussion_r255343819
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/opl3bankeditor/default.nix b/pkgs/tools/audio/opl3bankeditor/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchFromGitHub, cmake, qttools, alsaLib }:
> +
> +stdenv.mkDerivation rec {
> +  version = "2019-01-12";
> +  name = "OPL3BankEditor-${version}";

can be changed to `pname = "OPL3BankEditor";`
