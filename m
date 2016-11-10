From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] MAR1D: init at 0.2.0
Date: Thu, 10 Nov 2016 21:06:06 +0000
Message-ID: <20317.rc87485339@nixpkgs.nixlore.dev>
In-Reply-To: <20317.r8097428@nixpkgs.nixlore.dev>
References: <20317@nixpkgs.nixlore.dev> <20317.r8097428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20317#discussion_r87485339
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/MAR1D/default.nix b/pkgs/games/MAR1D/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  src = fetchFromGitHub {
> +    sha256 = "0x5a9kgzggdybphbgc7969kbrynxgdhk6481irgssizihkjj41bj";
> +    rev = "v${version}";
> +    repo = "fp_mario";
> +    owner = "olynch";
> +  };
> +
> +  buildInputs = [ cmake mesa_glu x11 xorg.libXrandr xorg.xinput xinput_calibrator doxygen libpthreadstubs xorg.libXi alsaLib alsaOss libao ];

These would look nicer one per line (ideally in alphabetical order)
