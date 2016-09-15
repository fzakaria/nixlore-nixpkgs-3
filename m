From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init mandoc at 1.13.4 & replace groff with it in libedit and bsdbuild
Date: Thu, 15 Sep 2016 09:13:01 +0000
Message-ID: <18619.rc78920210@nixpkgs.nixlore.dev>
In-Reply-To: <18619.rc78901011@nixpkgs.nixlore.dev>
References: <18619@nixpkgs.nixlore.dev> <18619.rc78901011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18619#discussion_r78920210
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mandoc/default.nix b/pkgs/tools/misc/mandoc/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  preConfigure = ''
> +    echo $configureLocal > configure.local
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "http://mdocml.bsd.lv/";
> +    description = "suite of tools compiling mdoc and man.";

thx :)
