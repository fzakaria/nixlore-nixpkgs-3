From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbs: init at 1.8
Date: Sun, 02 Jul 2017 17:01:37 +0000
Message-ID: <27015.rc125187781@nixpkgs.nixlore.dev>
In-Reply-To: <27015.patch.6fd51f96fe99@nixpkgs.nixlore.dev>
References: <27015@nixpkgs.nixlore.dev> <27015.patch.6fd51f96fe99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27015#discussion_r125187781
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/qbs/default.nix b/pkgs/development/tools/build-managers/qbs/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  buildInputs = with qt5; [
> +    qtbase
> +    qtscript
> +  ];
> +
> +  installFlags = [ "INSTALL_ROOT=$(out)" ];

Wrong type of parentheses?
