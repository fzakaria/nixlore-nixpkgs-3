From: "virusdave" <virusdave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison-ucm: init at 1.0.M1c alpha
Date: Wed, 07 Aug 2019 20:26:41 +0000
Message-ID: <66249.rc311747919@nixpkgs.nixlore.dev>
In-Reply-To: <66249.rc311721488@nixpkgs.nixlore.dev>
References: <66249@nixpkgs.nixlore.dev> <66249.rc311721488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66249#discussion_r311747919
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/unison/default.nix b/pkgs/development/compilers/unison/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  installPhase = ''
> +    mkdir -p ${placeholder "out"}/bin
> +
> +    ${gnutar}/bin/tar -zxf $src -C ${placeholder "out"}/bin
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "The Unison codebase manager & programming environment";

Not sure what you'd prefer to see here.  This software is called `ucm`, and it is (description) the `Unison Codebase Manager`.  What do you recommend i put here?  
"Programming environment" ?
"Codebase manager and Programming environment" ?
