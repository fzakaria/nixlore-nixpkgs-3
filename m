From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python tix module
Date: Wed, 04 Jan 2017 14:10:37 +0000
Message-ID: <21643.rc94588595@nixpkgs.nixlore.dev>
In-Reply-To: <21643.patch.3f499d3fb9d4@nixpkgs.nixlore.dev>
References: <21643@nixpkgs.nixlore.dev> <21643.patch.3f499d3fb9d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21643#discussion_r94588595
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tix/default.nix b/pkgs/development/libraries/tix/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "A widget library for Tcl/Tk";
> +    homepage    = http://tix.sourceforge.net/;
> +    platforms   = platforms.all;
> +    license     = with licenses; [
> +      bsd2 # tix
> +      gpl2 # patches from portage
> +    ];

would you like to maintain this package?
