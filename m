From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adafruit-ampy: Init at 1.0.5
Date: Tue, 18 Sep 2018 16:46:41 +0000
Message-ID: <46836.rc218509648@nixpkgs.nixlore.dev>
In-Reply-To: <46836.patch.9b352f552704@nixpkgs.nixlore.dev>
References: <46836@nixpkgs.nixlore.dev> <46836.patch.9b352f552704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46836#discussion_r218509648
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-dotenv/default.nix b/pkgs/development/python-modules/python-dotenv/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/theskumar/python-dotenv;
> +    description = "Reads the key,value pair from .env file and adds them to environment variable";
> +    platforms = platforms.all;
> +    license = licenses.bsd3;
> +    maintainers = [];

are you going to maintain this package?
