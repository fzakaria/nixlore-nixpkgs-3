From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] precice: init at 1.6.1
Date: Thu, 19 Dec 2019 17:16:15 +0000
Message-ID: <75509.rc359973393@nixpkgs.nixlore.dev>
In-Reply-To: <75509.patch.87c43082e334@nixpkgs.nixlore.dev>
References: <75509@nixpkgs.nixlore.dev> <75509.patch.87c43082e334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75509#discussion_r359973393
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/precice/default.nix b/pkgs/development/libraries/precice/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "00631zw6cpm67j35cwad04nwgfcvlxa8p660fwz30pgj2hzdx3d2";
> +  };
> +
> +  preConfigure = ''
> +       cmakeFlags="-DBUILD_SHARED_LIBS=ON -DPETSC=off"
> +         '';

indent is weird
