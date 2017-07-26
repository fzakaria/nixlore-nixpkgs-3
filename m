From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 1.9.5 -> 1.9.7
Date: Wed, 26 Jul 2017 11:56:33 +0000
Message-ID: <27293.rc129551160@nixpkgs.nixlore.dev>
In-Reply-To: <27293.patch.fd730542850d@nixpkgs.nixlore.dev>
References: <27293@nixpkgs.nixlore.dev> <27293.patch.fd730542850d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27293#discussion_r129551160
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vagrant/default.nix b/pkgs/development/tools/vagrant/default.nix
> @@ -132,6 +132,11 @@ in stdenv.mkDerivation rec {
>    '';
>  
>    postFixup = ''
> +    for lib in $out/opt/vagrant/embedded/gems/gems/ffi-1.9.18/ext/ffi_c/*.so*; do

Sorry, I meant the `ffi-1.9.18` bit.
