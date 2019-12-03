From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gebaar-libinput: init at 0.0.5
Date: Tue, 03 Dec 2019 15:47:20 +0000
Message-ID: <74896.rc353258277@nixpkgs.nixlore.dev>
In-Reply-To: <74896.patch.435b929d52c1@nixpkgs.nixlore.dev>
References: <74896@nixpkgs.nixlore.dev> <74896.patch.435b929d52c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74896#discussion_r353258277
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/gebaar-libinput/default.nix b/pkgs/tools/inputmethods/gebaar-libinput/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig cmake ];
> +  buildInputs = [
> +    libinput zlib
> +  ];
> +
> +  enableParallelBuilding = true;

cmake does this by default.
