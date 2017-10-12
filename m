From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Update Boost to 1.65 and make it default
Date: Thu, 12 Oct 2017 07:52:42 +0000
Message-ID: <29814.rc144216352@nixpkgs.nixlore.dev>
In-Reply-To: <29814.rc144216141@nixpkgs.nixlore.dev>
References: <29814@nixpkgs.nixlore.dev> <29814.rc144216141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29814#discussion_r144216352
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/default.nix b/pkgs/applications/altcoins/default.nix
> @@ -1,4 +1,4 @@
> -{ callPackage, boost155, boost162, boost163, openssl_1_1_0, haskellPackages, darwin, libsForQt5 }:
> +{ callPackage, boost155, boost162, openssl_1_1_0, haskellPackages, darwin, libsForQt5 }:

It's a subpackage tree, some altcoins seem to need older Boosts.
