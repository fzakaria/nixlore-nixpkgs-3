From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijul: 0.4.4 -> 0.6.0
Date: Mon, 12 Jun 2017 13:23:37 +0000
Message-ID: <26527.rc121390432@nixpkgs.nixlore.dev>
In-Reply-To: <26527.patch.1951578395ea@nixpkgs.nixlore.dev>
References: <26527@nixpkgs.nixlore.dev> <26527.patch.1951578395ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26527#discussion_r121390432
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/pijul/default.nix b/pkgs/applications/version-management/pijul/default.nix
> @@ -4,21 +4,21 @@ with rustPlatform;
> [...]
> -    sha256 = "8f133b7e14bfa84156c103126d53b12c6dfb996dcdebcf1091199ff9c77f3713";
> +    sha256 = "a6b066b49b25d1083320c5ab23941deee795e1fcbe1faa951e95189fd594cdb3";
>    };
>  
> -  sourceRoot = "${name}/pijul";
> +  sourceRoot = "pijul";
>  
> -  buildInputs = [ perl ]++ stdenv.lib.optionals stdenv.isDarwin

Cool. Now it becomes really lighter then git.
