From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve sequoia package expression
Date: Thu, 01 Aug 2019 14:25:18 +0000
Message-ID: <65724.rc309725302@nixpkgs.nixlore.dev>
In-Reply-To: <65724.rc309698291@nixpkgs.nixlore.dev>
References: <65724@nixpkgs.nixlore.dev> <65724.rc309698291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65724#discussion_r309725302
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5913,7 +5913,7 @@ in
>  
>    seqdiag = with python3Packages; toPythonApplication seqdiag;
>  
> -  sequoia-tool = callPackage ../tools/security/sequoia-tool { inherit (llvmPackages) libclang; };
> +  sequoia = callPackage ../tools/security/sequoia { };

Please read my next comment on this.
