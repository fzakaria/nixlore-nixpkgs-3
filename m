From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Overlays
Date: Mon, 05 Jun 2017 09:15:55 +0000
Message-ID: <26321.rc120070646@nixpkgs.nixlore.dev>
In-Reply-To: <26321.rc119805620@nixpkgs.nixlore.dev>
References: <26321@nixpkgs.nixlore.dev> <26321.rc119805620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26321#discussion_r120070646
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -63,31 +63,31 @@ a symbolic link to it in <filename>~/.config/nixpkgs/overlays/</filename> direct
> [...]
> +  rr = pkgssuper.callPackage ./pkgs/rr {
> +    stdenv = pkgsself.stdenv_32bit;
>    };
>  }
>  </programlisting>
> 
> -<para>The first argument, usually named <varname>self</varname>, corresponds to the final package
> +<para>The first argument, usually named <varname>pkgsself</varname>, corresponds to the final package

yep... https://github.com/NixOS/nixpkgs/pull/23669
