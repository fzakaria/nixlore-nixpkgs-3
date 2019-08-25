From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquidprompt: init at 2018-05-21
Date: Sun, 25 Aug 2019 21:19:54 +0000
Message-ID: <66429.rc317415324@nixpkgs.nixlore.dev>
In-Reply-To: <66429.patch.0c00a15e7532@nixpkgs.nixlore.dev>
References: <66429@nixpkgs.nixlore.dev> <66429.patch.0c00a15e7532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66429#discussion_r317415324
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/liquidprompt/default.nix b/pkgs/shells/liquidprompt/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "liquidprompt";
> +  version = "2018-05-21";

Please use ``unstable`` as per https://nixos.org/nixpkgs/manual/#sec-package-naming
