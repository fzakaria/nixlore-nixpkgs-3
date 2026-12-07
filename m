From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bifroest: init at 1.1.6, nixos/bifroest: init
Date: Mon, 07 Dec 2026 15:50:09 +0000
Message-ID: <585575.rc4827906950@nixpkgs.nixlore.dev>
In-Reply-To: <585575.patch.3b637b640f33@nixpkgs.nixlore.dev>
References: <585575@nixpkgs.nixlore.dev> <585575.patch.3b637b640f33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585575#discussion_r4827906950
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207155009.eSgcRt3SaNsKlLzmvSUGzU543Futan1KEmpCGgkgeU4@z>

> diff --git a/pkgs/by-name/bi/bifroest/package.nix b/pkgs/by-name/bi/bifroest/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +    outputHash = "sha256-nFStvGj2G13dQoGxFNccrR/3RRwql2cOZoLgSsa7KGA=";
> +    outputHashMode = "recursive";
> +  };
> +
> +  patches = [
> +    ./0001-relax-tool-version-check.patch
> +    ./0002-fix-wasm-permission-inheritance.patch
> +  ];

comments
