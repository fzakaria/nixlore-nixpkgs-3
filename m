From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init mandoc at 1.13.4 & replace groff with it in libedit and bsdbuild
Date: Thu, 15 Sep 2016 07:08:10 +0000
Message-ID: <18619.rc78901051@nixpkgs.nixlore.dev>
In-Reply-To: <18619.patch.c52889228024@nixpkgs.nixlore.dev>
References: <18619@nixpkgs.nixlore.dev> <18619.patch.c52889228024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18619#discussion_r78901051
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mandoc/default.nix b/pkgs/tools/misc/mandoc/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "http://mdocml.bsd.lv/";
> +    description = "suite of tools compiling mdoc and man.";
> +    license = licenses.bsd3;
> +    platforms = platforms.all;
> +  };

Would you like to maintain the package?
