From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tahoe-lafs: 1.12.1 -> 1.13.0
Date: Wed, 13 Feb 2019 23:15:06 +0000
Message-ID: <53873.rc256631239@nixpkgs.nixlore.dev>
In-Reply-To: <53873.rc255557441@nixpkgs.nixlore.dev>
References: <53873@nixpkgs.nixlore.dev> <53873.rc255557441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53873#discussion_r256631239
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/p2p/tahoe-lafs/default.nix b/pkgs/tools/networking/p2p/tahoe-lafs/default.nix
> @@ -56,7 +56,7 @@ pythonPackages.buildPythonApplication rec {
>    propagatedBuildInputs = with pythonPackages; [
>      twisted foolscap nevow simplejson zfec pycryptopp darcsver
>      setuptoolsTrial setuptoolsDarcs pycrypto pyasn1 zope_interface
> -    service-identity pyyaml
> +    service-identity pyyaml magic-wormhole hypothesis treq

@MostAwesomeDude I added it to checkInputs, and everything seems to still work
