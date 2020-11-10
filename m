From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spdlib: init at 3.3.0
Date: Tue, 10 Nov 2020 01:17:20 +0000
Message-ID: <45446.rc520224250@nixpkgs.nixlore.dev>
In-Reply-To: <45446.rc232510418@nixpkgs.nixlore.dev>
References: <45446@nixpkgs.nixlore.dev> <45446.rc232510418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45446#discussion_r520224250
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/LAStools/default.nix b/pkgs/development/libraries/LAStools/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, fetchFromGitHub, cmake, fetchurl}:
> +stdenv.mkDerivation rec {
> +
> +  version = "180812";
> +  name = "LAStools-${version}";

@samueldr ... I'd like to pick this up in #103253 because I agree with @mpickering
