From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bfd, opcodes: Init separate derivations for binutils libraries
Date: Fri, 10 Nov 2017 22:19:23 +0000
Message-ID: <30484.rc150350516@nixpkgs.nixlore.dev>
In-Reply-To: <30484@nixpkgs.nixlore.dev>
References: <30484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30484#discussion_r150350516
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/binutils-opcodes/default.nix b/pkgs/development/libraries/binutils-opcodes/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    "--enable-install-libbfd"
> +    "--enable-shared"
> +  ];
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "A library from binutils for manipulating machine code.";

Style: no period at the end.
