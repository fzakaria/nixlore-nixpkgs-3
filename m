From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xilinx-bootgen: xilinx_v2024.2 -> xilinx_v2026.2
Date: Sun, 20 Dec 2026 17:34:53 +0000
Message-ID: <604940.rc4994170937@nixpkgs.nixlore.dev>
In-Reply-To: <604940.patch.a5207e7b2642@nixpkgs.nixlore.dev>
References: <604940@nixpkgs.nixlore.dev> <604940.patch.a5207e7b2642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604940#discussion_r4994170937
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220173453.6MCGh7N4wc6jrSgAN213F_ieRWiE6xQPfCAF-oH-Rvo@z>

> diff --git a/pkgs/by-name/xi/xilinx-bootgen/package.nix b/pkgs/by-name/xi/xilinx-bootgen/package.nix
> @@ -8,27 +8,27 @@
> [...]
> +    hash = "sha256-OWevI0fckwRmEnezKIbPu9gR1Ku2aVgZeyItehnEQ3g=";
>    };
>  
>    buildInputs = [ openssl ];
>  
>    enableParallelBuilding = true;
>  
>    installPhase = ''

While we're at it, can we add `runHook` here for pre and post install?
