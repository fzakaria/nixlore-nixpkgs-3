From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-gone: init at 0.1.2
Date: Mon, 08 Jul 2019 23:08:22 +0000
Message-ID: <64433.rc301336385@nixpkgs.nixlore.dev>
In-Reply-To: <64433.patch.9719889377dd@nixpkgs.nixlore.dev>
References: <64433@nixpkgs.nixlore.dev> <64433.patch.9719889377dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64433#discussion_r301336385
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-gone/default.nix b/pkgs/applications/version-management/git-and-tools/git-gone/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "0vgkx227wpg9l2zza6446wzshjhnrhba3qhabibn4gg8wwcqmmxf";
> +  };
> +
> +  cargoSha256 = "11h2whlgjhg3j98a9w9k29njj89wx93w0dcyf981985flin709sx";
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +
> +  buildInputs = [ openssl curl ]

On NixOS I didn't need `curl`.
