From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gif-for-cli: init and pythonPackages.x256: init at 0.0.3
Date: Sat, 15 Dec 2018 09:21:35 +0000
Message-ID: <52178.rc241943604@nixpkgs.nixlore.dev>
In-Reply-To: <52178.r185348521@nixpkgs.nixlore.dev>
References: <52178@nixpkgs.nixlore.dev> <52178.r185348521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52178#discussion_r241943604
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gif-for-cli/default.nix b/pkgs/tools/misc/gif-for-cli/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "google";
> +    repo = "gif-for-cli";
> +    rev = "master";
> +    sha256 = "1rj8wjfsabn27k1ds7a5fdqgf2r28zpz4lvhbzssjfj1yf0mfh7s";
> +  };
> +
> +  propagatedBuildInputs = [ ffmpeg zlib libjpeg python3Packages.pillow python3Packages.requests python3Packages.x256 ];

only python packages belong here
