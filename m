From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] google-music-scripts: init at 3.0.0
Date: Fri, 18 Jan 2019 01:02:47 +0000
Message-ID: <53782.rc248897056@nixpkgs.nixlore.dev>
In-Reply-To: <53782.patch.a323466604fc@nixpkgs.nixlore.dev>
References: <53782@nixpkgs.nixlore.dev> <53782.patch.a323466604fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53782#discussion_r248897056
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-music/default.nix b/pkgs/development/python-modules/google-music/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    google-music-proto
> +    protobuf
> +    requests_oauthlib
> +    tenacity
> +  ];
> +
> +  disabled = !(isPy3k && pythonAtLeast "3.6");
> +

Not seeing tests here also.
