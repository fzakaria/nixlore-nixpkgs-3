From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Gif for cli
Date: Tue, 18 Dec 2018 01:52:08 +0000
Message-ID: <52201.rc242383419@nixpkgs.nixlore.dev>
In-Reply-To: <52201.rc241945965@nixpkgs.nixlore.dev>
References: <52201@nixpkgs.nixlore.dev> <52201.rc241945965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52201#discussion_r242383419
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gif-for-cli/default.nix b/pkgs/tools/misc/gif-for-cli/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = "gif-for-cli";
> +    rev = "master";
> +    sha256 = "1rj8wjfsabn27k1ds7a5fdqgf2r28zpz4lvhbzssjfj1yf0mfh7s";
> +  };
> +
> +  checkInputs = [ python3Packages.coverage ];
> +  buildInputs = [ ffmpeg zlib libjpeg ];
> +  propagatedBuildInputs = [ python3Packages.pillow python3Packages.requests python3Packages.x256 ];

my bad i commited the suggestion here and forgot to pull the package, after the next change I forced pushed
