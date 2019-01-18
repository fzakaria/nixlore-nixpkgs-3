From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] google-music-scripts: init at 3.0.0
Date: Fri, 18 Jan 2019 00:46:47 +0000
Message-ID: <53782.rc248894320@nixpkgs.nixlore.dev>
In-Reply-To: <53782.patch.e27bef23f133@nixpkgs.nixlore.dev>
References: <53782@nixpkgs.nixlore.dev> <53782.patch.e27bef23f133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53782#discussion_r248894320
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-music-proto/default.nix b/pkgs/development/python-modules/google-music-proto/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    audio-metadata
> +    marshmallow
> +    pendulum
> +    protobuf
> +  ];
> +
> +  disabled = !(isPy3k && pythonAtLeast "3.6");
> +

Not seeing any tests here also.
