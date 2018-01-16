From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [RFC] get lua support closer to python
Date: Tue, 16 Jan 2018 08:38:30 +0000
Message-ID: <33903.rc161688020@nixpkgs.nixlore.dev>
In-Reply-To: <33903.patch.9018446909cb@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev> <33903.patch.9018446909cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903#discussion_r161688020
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-generated-packages.nix b/pkgs/top-level/lua-generated-packages.nix
> @@ -0,0 +1,279 @@
> [...]
> +;
> +
> +
> +coxpcall = buildLuaPackage rec {
> +src= fetchurl {
> +
> +# url=http://luarocks.org/manifests/teto/coxpcall-scm-1.src.rock;
> +# sha256="0cz1m32kxi5zx6s69vxdldaafmzqj5wwr69i93abmlz15nx2bqpf";

Does your generator also add comments?
