From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scopes: init
Date: Wed, 25 Nov 2020 22:39:14 +0000
Message-ID: <61209.rc530677900@nixpkgs.nixlore.dev>
In-Reply-To: <61209.patch.2e7b28b52628@nixpkgs.nixlore.dev>
References: <61209@nixpkgs.nixlore.dev> <61209.patch.2e7b28b52628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61209#discussion_r530677900
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spirv-cross/default.nix b/pkgs/development/libraries/spirv-cross/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +    sha256 = "0vd5cib03qrxwbb82rrqvffz70b3w5ml7jf5nx63zj4b89hhl1rc";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = with stdenv.lib; {
> +    inherit (src.meta) homepage;
> +    description = "Parse and convert SPIR-V to other shader languages";

maintainers and platforms missing.
