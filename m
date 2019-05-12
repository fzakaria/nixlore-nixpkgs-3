From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: document default build scripts filename
Date: Sun, 12 May 2019 09:06:43 +0000
Message-ID: <61350.rc283127218@nixpkgs.nixlore.dev>
In-Reply-To: <61350.patch.de5638080b29@nixpkgs.nixlore.dev>
References: <61350@nixpkgs.nixlore.dev> <61350.patch.de5638080b29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61350#discussion_r283127218
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -747,7 +747,8 @@ passthru.updateScript = [ ../../update.sh pname "--requested-release=unstable" ]
>     latter is convenient from a build script. However, typically one only wants
>     to <emphasis>add</emphasis> some commands to a phase, e.g. by defining
>     <literal>postInstall</literal> or <literal>preFixup</literal>, as skipping
> -   some of the default actions may have unexpected consequences.
> +   some of the default actions may have unexpected consequences. The default
> +   script for each phase is defined in the package stdenv/setup.

I'm not sure if that's really clear.  Perhaps "file `pkgs/stdenv/generic/setup.sh`"?
