From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tikzit: init at 2.0
Date: Fri, 26 Oct 2018 18:51:06 +0000
Message-ID: <48885.rc228631701@nixpkgs.nixlore.dev>
In-Reply-To: <48885.patch.e104c0a40eeb@nixpkgs.nixlore.dev>
References: <48885@nixpkgs.nixlore.dev> <48885.patch.e104c0a40eeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48885#discussion_r228631701
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/tikzit/default.nix b/pkgs/applications/graphics/tikzit/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    url = "https://github.com/tikzit/tikzit/archive/v${version}.tar.gz";
> +    sha256 = "15gjnkm4nzm49bmmsfs4xs24vknr7i16fwi1830rh8mcp0qlba6i";
> +  };
> +
> +  nativeBuildInputs = [ qmake bison flex ];
> +
> +  meta = with stdenv.lib; {
> +    description = "TikZiT is a graphical tool for rapidly creating graphs and string diagrams using PGF/TikZ.";

the period at the end should be removed according to https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md
