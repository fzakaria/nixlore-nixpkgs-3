From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nncp: init at 5.3.3
Date: Sat, 26 Sep 2020 08:32:43 +0000
Message-ID: <75772.rc495432282@nixpkgs.nixlore.dev>
In-Reply-To: <75772.rc495428129@nixpkgs.nixlore.dev>
References: <75772@nixpkgs.nixlore.dev> <75772.rc495428129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75772#discussion_r495432282
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nncp/default.nix b/pkgs/tools/misc/nncp/default.nix
> @@ -0,0 +1,55 @@
> +{ stdenv, go, fetchurl, curl, perl, genericUpdater, writeShellScript }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "nncp";
> +  version = "5.3.3";
> +
> +  buildInputs = [ go ];

done. thanks for being reviewed so hard. :-)
