From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Sun, 31 Dec 2017 01:27:45 +0000
Message-ID: <26805.rc159132221@nixpkgs.nixlore.dev>
In-Reply-To: <26805.rc159116077@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.rc159116077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r159132221
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -179,68 +179,285 @@ genericBuild
>  </section>
> 
> -<section xml:id="ssec-stdenv-attributes"><title>Attributes</title>
> +<section xml:id="ssec-stdenv-dependencies"><title>Specifying dependencies</title>
> +
> +<para>
> +  As described in the Nix manual, almost any drv file store path in the a new derivation's attribute set will in fact induce a dependency on that derivation.

Fixed! (commenting cause sometimes github seems to mark them out of date sooner)
