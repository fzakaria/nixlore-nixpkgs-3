From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] soapysdr+plugins: init at 0.6.1
Date: Wed, 25 Apr 2018 21:22:58 +0000
Message-ID: <39504.rc184210081@nixpkgs.nixlore.dev>
In-Reply-To: <39504.patch.42297b0e1ce0@nixpkgs.nixlore.dev>
References: <39504@nixpkgs.nixlore.dev> <39504.patch.42297b0e1ce0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39504#discussion_r184210081
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/limesuite/default.nix b/pkgs/applications/misc/limesuite/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    gnuplot
> +    libusb1
> +    soapysdr
> +    mesa_glu
> +    libX11
> +  ];
> +
> +  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];

this is the default.
