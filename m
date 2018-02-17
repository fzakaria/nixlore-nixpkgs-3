From: "yuriaisaka" <yuriaisaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpp-gsl: init at unstable-2018-02-15
Date: Sat, 17 Feb 2018 18:00:51 +0000
Message-ID: <34998.rc168928417@nixpkgs.nixlore.dev>
In-Reply-To: <34998.rc168846712@nixpkgs.nixlore.dev>
References: <34998@nixpkgs.nixlore.dev> <34998.rc168846712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34998#discussion_r168928417
X-GitHub-Login: yuriaisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cpp-gsl/default.nix b/pkgs/development/libraries/cpp-gsl/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    homepage = https://github.com/Microsoft/GSL;
> +    description = "C++ Core Guideline support library";
> +    longDescription = ''
> +     The Guideline Support Library (GSL) contains functions and types that are suggested for
> +     use by the C++ Core Guidelines maintained by the Standard C++ Foundation.
> +     This package contains Microsoft's implementation of GSL.
> +    '';
> +    platforms = with stdenv.lib.platforms; linux ++ darwin;

I think you are right, thanks! Updated the PR.
