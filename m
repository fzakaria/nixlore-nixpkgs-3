From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperledger-fabric: init at 1.3.0
Date: Thu, 20 Dec 2018 17:49:56 +0000
Message-ID: <52551.rc243361810@nixpkgs.nixlore.dev>
In-Reply-To: <52551.rc243320324@nixpkgs.nixlore.dev>
References: <52551@nixpkgs.nixlore.dev> <52551.rc243320324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52551#discussion_r243361810
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hyperledger-fabric/default.nix b/pkgs/tools/misc/hyperledger-fabric/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  name = "hyperledger-fabric-${version}";

I forgot about this, fixed. Thanks!
