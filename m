From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overlay: doc update for self/super -> final/previous
Date: Mon, 30 Oct 2017 10:45:51 +0000
Message-ID: <30958.rc147668030@nixpkgs.nixlore.dev>
In-Reply-To: <30958.patch.5d5927f59faa@nixpkgs.nixlore.dev>
References: <30958@nixpkgs.nixlore.dev> <30958.patch.5d5927f59faa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30958#discussion_r147668030
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -88,35 +88,35 @@ as <filename>overlays.nix</filename> and imported as the value of <literal>nixpk
> [...]
> +  rr = previous.callPackage ./pkgs/rr {
> +    stdenv = final.stdenv_32bit;
>    };
>  }
>  </programlisting>
> 
> -<para>The first argument (<varname>self</varname>) corresponds to the final package
> +<para>The first argument (<varname>final</varname>) corresponds to the previous package

Bad rewrite again :/
