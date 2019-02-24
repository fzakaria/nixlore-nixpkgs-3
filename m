From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Sun, 24 Feb 2019 13:59:13 +0000
Message-ID: <55422.rc259622078@nixpkgs.nixlore.dev>
In-Reply-To: <55422.rc257514030@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev> <55422.rc257514030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#discussion_r259622078
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/cli11/default.nix b/pkgs/development/tools/misc/cli11/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  cmakeFlags = [
> +    "-DCLI11_TESTING=OFF"

fixed
