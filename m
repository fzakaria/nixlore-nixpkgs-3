From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spirv-cross: init at 2020-01-16
Date: Sun, 23 Feb 2020 19:12:33 +0000
Message-ID: <79454.rc383030416@nixpkgs.nixlore.dev>
In-Reply-To: <79454.patch.9acb7daac221@nixpkgs.nixlore.dev>
References: <79454@nixpkgs.nixlore.dev> <79454.patch.9acb7daac221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79454#discussion_r383030416
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/spirv-cross/default.nix b/pkgs/tools/graphics/spirv-cross/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    sha256 = "03yg3xl8csxqqdc56yzfla92vna2k3zxrflg75vijarkhna47kjq";
> +  };
> +
> +  nativeBuildInputs = [ cmake python3 ];
> +
> +  meta = with stdenv.lib; {
> +    description = "SPIRV-Cross is a practical tool and library for performing reflection on SPIR-V and disassembling SPIR-V back to high level languages";
> +    homepage    = https://github.com/KhronosGroup/SPIRV-Cross;

```suggestion
    homepage    = "https://github.com/KhronosGroup/SPIRV-Cross";
```
