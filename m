From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding kafkacat
Date: Tue, 26 Sep 2017 06:19:01 +0000
Message-ID: <29792.rc140965557@nixpkgs.nixlore.dev>
In-Reply-To: <29792.patch.b62012fe2d4a@nixpkgs.nixlore.dev>
References: <29792@nixpkgs.nixlore.dev> <29792.patch.b62012fe2d4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29792#discussion_r140965557
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kafkacat/default.nix b/pkgs/development/tools/kafkacat/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "1fgs04rclgfwri6vd9lj0mw545nmscav9p6kh7r28k5ap2g0gak5";
> +  };
> +
> +  buildInputs = [ zlib perl pkgconfig rdkafka yajl ];
> +
> +  # NIX_CFLAGS_COMPILE = "-Wno-error=strict-overflow";
> +
> +  # configureFlags = stdenv.lib.optionals stdenv.isDarwin [ "--disable-ssl" ];

What is about the commented-out code?
