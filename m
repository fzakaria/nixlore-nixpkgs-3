From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixopsUnstable: don't depend on external URLs
Date: Tue, 21 Nov 2017 02:51:36 +0000
Message-ID: <31869.rc152167722@nixpkgs.nixlore.dev>
In-Reply-To: <31869.patch.96b243be4344@nixpkgs.nixlore.dev>
References: <31869@nixpkgs.nixlore.dev> <31869.patch.96b243be4344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31869#discussion_r152167722
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nixops/unstable.nix b/pkgs/tools/package-management/nixops/unstable.nix
> @@ -1,10 +1,39 @@
> -{ callPackage, fetchurl }:
> -
> -callPackage ./generic.nix (rec {
> -  version = "2017-05-22";
> -  src = fetchurl {
> -    # Sadly hydra doesn't offer download links
> -    url = "https://static.domenkozar.com/nixops-1.5.1pre2169_8f4a67c.tar.bz2";

Yikes! Nice improvement!
