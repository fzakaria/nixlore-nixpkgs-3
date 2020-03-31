From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spirv-cross: init at 2020-01-16
Date: Tue, 31 Mar 2020 15:21:07 +0000
Message-ID: <79454.rc401000124@nixpkgs.nixlore.dev>
In-Reply-To: <79454.patch.9acb7daac221@nixpkgs.nixlore.dev>
References: <79454@nixpkgs.nixlore.dev> <79454.patch.9acb7daac221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79454#discussion_r401000124
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/spirv-cross/default.nix b/pkgs/tools/graphics/spirv-cross/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    rev = "${version}";
> +    sha256 = "0n9v8ynpwwkwcqzsb7qjl8nfy08pgmb9mn9w5hm9l1pxw6bfg1r0";
> +  };
> +
> +  nativeBuildInputs = [ cmake python3 ];
> +
> +  meta = with stdenv.lib; {
> +    description = "SPIRV-Cross is a practical tool and library for performing reflection on SPIR-V and disassembling SPIR-V back to high level languages";

See https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes. Also it may be worth considering the shorter first sentence in the README instead.
