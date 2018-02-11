From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ibus-kkc engine support
Date: Sun, 11 Feb 2018 07:50:04 +0000
Message-ID: <34416.rc167424110@nixpkgs.nixlore.dev>
In-Reply-To: <34416.patch.dc856dca2374@nixpkgs.nixlore.dev>
References: <34416@nixpkgs.nixlore.dev> <34416.patch.dc856dca2374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34416#discussion_r167424110
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/marisa/default.nix b/pkgs/development/python-modules/marisa/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  nativeBuildInputs = [ swig marisa ];
> +  buildinputs = [ marisa ];
> +
> +  sourceRoot = "${src.name}/bindings/python";
> +
> +  meta = with stdenv.lib; {
> +    description = "Python binding for marisa package (do not confuse with marisa-trie python bindings)";

yet the homepage does point to marisa-trie ?
