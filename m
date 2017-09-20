From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nifticlib: init at 2.0.0
Date: Wed, 20 Sep 2017 22:12:49 +0000
Message-ID: <29613.rc140106633@nixpkgs.nixlore.dev>
In-Reply-To: <29613.rc140104255@nixpkgs.nixlore.dev>
References: <29613@nixpkgs.nixlore.dev> <29613.rc140104255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29613#discussion_r140106633
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/biology/nifticlib/default.nix b/pkgs/development/libraries/science/biology/nifticlib/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname    = "nifticlib";
> +  pversion = "2.0.0";
> +  name  = "${pname}-${pversion}";
> +
> +  src = fetchurl {
> +    url    = "https://downloads.sourceforge.net/project/${pname}/${pname}/${pname}_2_0_0/${name}.tar.gz";
> +    sha256 = "123z9bwzgin5y8gi5ni8j217k7n683whjsvg0lrpii9flgk8isd3";

Looks like Sourceforge isn't giving the same file each time ...
