From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flips: init at unstable-2020-10-02
Date: Wed, 08 Apr 2020 15:56:42 +0000
Message-ID: <82860.rc405633169@nixpkgs.nixlore.dev>
In-Reply-To: <82860.patch.e22e2a508036@nixpkgs.nixlore.dev>
References: <82860@nixpkgs.nixlore.dev> <82860.patch.e22e2a508036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82860#discussion_r405633169
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/flips/default.nix b/pkgs/tools/compression/flips/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner = "Alcaro";
> +    repo = "Flips";
> +    rev = "24e6c77eb8d1ed6d0eb6da400c67ea229eca2278";
> +    sha256 = "17b9mbpj59w6n5nin9g98rz4q9nz42m5wdir53jaw8cglz9xmsyp";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config wrapGAppsHook ];
> +  buildInputs = [ gtk3 ];

Can we make it use libdivsufsort from nixpkgs?
