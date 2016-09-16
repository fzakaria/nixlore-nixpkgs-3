From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildbot: 0.9.0rc2 -> 0.9.0rc3
Date: Fri, 16 Sep 2016 15:29:14 +0000
Message-ID: <18647.rc79193121@nixpkgs.nixlore.dev>
In-Reply-To: <18647.rc79188876@nixpkgs.nixlore.dev>
References: <18647@nixpkgs.nixlore.dev> <18647.rc79188876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18647#discussion_r79193121
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/buildbot/default.nix b/pkgs/development/tools/build-managers/buildbot/default.nix
> @@ -7,10 +7,10 @@
> [...]
> +  version = "0.9.0rc3";
>    src = fetchurl {
>      url = "mirror://pypi/b/${pname}/${name}.tar.gz";
> -    sha256 = "06xzbjzji3by4hldwr850fc989ymsfl2s8nil21klv2g00dgmcmk";
> +    sha256 = "18238n9l0pfivb23csy5lnkx91fcm4jgmhxn03f2nfnp00rlppzb";
>    };
>  
>    buildInputs = with pythonPackages; [

removed.
