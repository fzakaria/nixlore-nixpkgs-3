From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Criterion package
Date: Sat, 11 Aug 2018 18:28:08 +0000
Message-ID: <44911.rc209434216@nixpkgs.nixlore.dev>
In-Reply-To: <44911.patch.2fa8d0363047@nixpkgs.nixlore.dev>
References: <44911@nixpkgs.nixlore.dev> <44911.patch.2fa8d0363047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44911#discussion_r209434216
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boxfort/default.nix b/pkgs/development/libraries/boxfort/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  buildInputs = [ cmake ];
> +
> +  meta = {
> +    homepage = "https://github.com/diacritic/BoxFort";
> +    description = "A simple, cross-platform sandboxing C library powering Criterion.";

The description should not end with a period: see https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md
