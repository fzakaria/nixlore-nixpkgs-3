From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidcheck: init at unstable-2018-09-27
Date: Mon, 08 Oct 2018 17:43:33 +0000
Message-ID: <48048.rc223445813@nixpkgs.nixlore.dev>
In-Reply-To: <48048.patch.de2f79467d20@nixpkgs.nixlore.dev>
References: <48048@nixpkgs.nixlore.dev> <48048.patch.de2f79467d20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48048#discussion_r223445813
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rapidcheck/default.nix b/pkgs/development/libraries/rapidcheck/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, cmake, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec{
> +  name = "rapidcheck-${version}";
> +  version = "git-20180927";

On package naming [the manual](https://nixos.org/nixpkgs/manual/#sec-package-naming) would rather suggest **rapidcheck-unstable-2018-09-27**
