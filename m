From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openmpi: 3.1.3 -> 4.0.0
Date: Tue, 19 Feb 2019 20:14:04 +0000
Message-ID: <54877.rc258210748@nixpkgs.nixlore.dev>
In-Reply-To: <54877.patch.47a774527dc7@nixpkgs.nixlore.dev>
References: <54877@nixpkgs.nixlore.dev> <54877.patch.47a774527dc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54877#discussion_r258210748
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/globalarrays/default.nix b/pkgs/development/libraries/globalarrays/default.nix
> @@ -15,6 +15,8 @@ in stdenv.mkDerivation {
>      sha256 = "07i2idaas7pq3in5mdqq5ndvxln5q87nyfgk3vzw85r72c4fq5jh";
>    };
>  
> +  patches = [ ./openmpi4.patch  ];

Can you add a comment with a link to this patch being submitted upstream or an explanation for why this patch is specific to nixpkgs?
