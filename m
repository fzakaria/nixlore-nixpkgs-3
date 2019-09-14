From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chiaki: init at 1.0.3
Date: Sat, 14 Sep 2019 23:55:11 +0000
Message-ID: <68806.rc324441479@nixpkgs.nixlore.dev>
In-Reply-To: <68806.patch.9165e72c7f02@nixpkgs.nixlore.dev>
References: <68806@nixpkgs.nixlore.dev> <68806.patch.9165e72c7f02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68806#discussion_r324441479
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/chiaki/default.nix b/pkgs/games/chiaki/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    cmake pkgconfig protobuf python3Packages.python python3Packages.protobuf
> +  ];
> +  buildInputs = [ ffmpeg libopus qtbase qtmultimedia qtsvg protobuf SDL2 ];
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    homepage = https://github.com/thestr4ng3r/chiaki;

Please quote if you don't mind.
