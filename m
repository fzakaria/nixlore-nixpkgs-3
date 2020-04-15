From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add BLAS/LAPACK switching mechanism
Date: Wed, 15 Apr 2020 16:31:24 +0000
Message-ID: <83888.rc408976682@nixpkgs.nixlore.dev>
In-Reply-To: <83888.patch.d83e9c95738d@nixpkgs.nixlore.dev>
References: <83888@nixpkgs.nixlore.dev> <83888.patch.d83e9c95738d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83888#discussion_r408976682
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -102,6 +102,10 @@ in
>  
>    ### BUILD SUPPORT
>  
> +  auditBlasHook = makeSetupHook

Should give this a name. (Really, they all should have names, but that's a mass rebuild we've put off.)
