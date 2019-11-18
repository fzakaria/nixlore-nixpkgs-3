From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-fast-syntax-highlighting:init at 1.54
Date: Mon, 18 Nov 2019 02:36:31 +0000
Message-ID: <65429.rc347183016@nixpkgs.nixlore.dev>
In-Reply-To: <65429.patch.48a7d3659e38@nixpkgs.nixlore.dev>
References: <65429@nixpkgs.nixlore.dev> <65429.patch.48a7d3659e38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65429#discussion_r347183016
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-fast-syntax-highlighting/default.nix b/pkgs/shells/zsh/zsh-fast-syntax-highlighting/default.nix
> @@ -0,0 +1,41 @@
> +{ stdenv, lib, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "zsh-fast-syntax-highlighting";
> +  version = "2019-07-20";

According to https://nixos.org/nixpkgs/manual/#sec-package-naming this should read something like "unstable-2019-07-20"
Why use a specific revision if there are (newer) tagged releases? https://github.com/zdharma/fast-syntax-highlighting/releases
