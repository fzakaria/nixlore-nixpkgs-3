From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] updated rustBeta & rustNightly; renamed rustUnstable to rustNightly
Date: Tue, 29 Nov 2016 10:10:29 +0000
Message-ID: <20780.rc89977444@nixpkgs.nixlore.dev>
In-Reply-To: <20780.patch.c73a9d69763b@nixpkgs.nixlore.dev>
References: <20780@nixpkgs.nixlore.dev> <20780.patch.c73a9d69763b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20780#discussion_r89977444
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/nightlyBin.nix b/pkgs/development/compilers/rust/nightlyBin.nix
> @@ -48,12 +48,6 @@ rec {
>            --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
>            "$out/bin/rustc"
>        ''}
> -

i removed it as you requested
