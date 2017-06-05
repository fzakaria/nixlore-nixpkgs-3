From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Overlays
Date: Mon, 05 Jun 2017 09:13:24 +0000
Message-ID: <26321.rc120070276@nixpkgs.nixlore.dev>
In-Reply-To: <26321.rc119805620@nixpkgs.nixlore.dev>
References: <26321@nixpkgs.nixlore.dev> <26321.rc119805620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26321#discussion_r120070276
X-GitHub-Login: Mic92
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

apparently the same notation is used in `doc/language-frameworks/python.md`. It also imports from `<nixpkgs` there.
