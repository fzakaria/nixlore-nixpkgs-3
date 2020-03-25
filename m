From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pfsshell: init at 1.1.0
Date: Wed, 25 Mar 2020 20:26:32 +0000
Message-ID: <79142.rc398146753@nixpkgs.nixlore.dev>
In-Reply-To: <79142.patch.14a416884691@nixpkgs.nixlore.dev>
References: <79142@nixpkgs.nixlore.dev> <79142.patch.14a416884691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79142#discussion_r398146753
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/pfsshell/default.nix b/pkgs/tools/filesystems/pfsshell/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    owner = "uyjulian";
> +    repo = "pfsshell";
> +    rev = "v${version}";
> +    sha256 = "10bkihb6qwh2difmrrxsaszq1rhgq0gw55l1hry0nilkr7l6i62v";
> +  };
> +
> +  nativeBuildInputs = [ meson ninja ];
> +  hardeningDisable = [ "format" "fortify" ];

perhaps add a comment as to why these are necessary?
