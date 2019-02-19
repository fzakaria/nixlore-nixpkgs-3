From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Tue, 19 Feb 2019 23:06:23 +0000
Message-ID: <55422.rc258269654@nixpkgs.nixlore.dev>
In-Reply-To: <55422.rc257514112@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev> <55422.rc257514112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#discussion_r258269654
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ethminer/default.nix b/pkgs/tools/misc/ethminer/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    "-Djsoncpp_DIR=${jsoncpp}/lib/cmake/jsoncpp"
> +    "-Dethash_DIR=${ethash}/lib"
> +    "-DCLI11_DIR=${cli11}"
> +  ];
> +
> +  nativeBuildInputs = [
> +    cmake
> +    cli11

done
