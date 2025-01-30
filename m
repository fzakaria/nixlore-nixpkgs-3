From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snarkos: 2.2.7 -> 5.1.1
Date: Thu, 30 Jan 2025 19:03:03 +0000
Message-ID: <378092.rc1936141208@nixpkgs.nixlore.dev>
In-Reply-To: <378092.rc1936138592@nixpkgs.nixlore.dev>
References: <378092@nixpkgs.nixlore.dev> <378092.rc1936138592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378092#discussion_r1936141208
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250130190303.2TIba_X0V5BoEM60ea-Q7WDB-qlaqqqH1uYUzoSnljw@z>

> diff --git a/pkgs/applications/blockchains/snarkos/default.nix b/pkgs/applications/blockchains/snarkos/default.nix
> @@ -1,62 +1,30 @@
> [...]
> -    description = "Decentralized Operating System for Zero-Knowledge Applications";
> -    homepage = "https://snarkos.org";
> +    description =
> +      "Decentralized Operating System for Zero-Knowledge Applications";
> +    homepage = "https://github.com/provableHQ/snarkOS";
>      license = licenses.asl20;
>      maintainers = with maintainers; [ happysalada ];
>      platforms = platforms.unix;

And then...
