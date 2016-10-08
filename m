From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mk wrapper fixes
Date: Sat, 08 Oct 2016 05:42:22 +0000
Message-ID: <19328.rc82496300@nixpkgs.nixlore.dev>
In-Reply-To: <19328.patch.dd58d24fa612@nixpkgs.nixlore.dev>
References: <19328@nixpkgs.nixlore.dev> <19328.patch.dd58d24fa612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19328#discussion_r82496300
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -1200,7 +1228,7 @@ echo @foo@
> 
>  <programlisting>
>  #! /nix/store/bmwp0q28cf21...-bash-3.2-p39/bin/sh
> -PATH=/nix/store/68afga4khv0w...-coreutils-6.12/bin
> +//PATH=/nix/store/68afga4khv0w...-coreutils-6.12/bin

What does the `//` do or change here?
