From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.secretspec: init at 0.22.0
Date: Fri, 25 Dec 2026 20:47:10 +0000
Message-ID: <601349.rc5057065890@nixpkgs.nixlore.dev>
In-Reply-To: <601349.rc5056923711@nixpkgs.nixlore.dev>
References: <601349@nixpkgs.nixlore.dev> <601349.rc5056923711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601349#discussion_r5057065890
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/secretspec/default.nix b/pkgs/development/python-modules/secretspec/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    rustPlatform.bindgenHook
> +    cmake
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    llvmPackages.libclang.lib
> +  ];

I was able to remove it. :)
