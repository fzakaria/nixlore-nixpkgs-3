From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustc: 1.34.2 -> 1.35.0
Date: Fri, 28 Jun 2019 18:58:24 +0000
Message-ID: <63099.rc298713384@nixpkgs.nixlore.dev>
In-Reply-To: <63099.patch.ca410e492a4e@nixpkgs.nixlore.dev>
References: <63099@nixpkgs.nixlore.dev> <63099.patch.ca410e492a4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63099#discussion_r298713384
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/binaryBuild.nix b/pkgs/development/compilers/rust/binaryBuild.nix
> @@ -85,7 +75,8 @@ rec {
>        license = [ licenses.mit licenses.asl20 ];
>      };
>  
> -    buildInputs = [ makeWrapper bash ] ++ stdenv.lib.optional stdenv.isDarwin Security;
> +    buildInputs = [ makeWrapper bash ]

@Mic92 do you remember why you added bash here?
