From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] added pythonPackages.tensorboardX
Date: Tue, 20 Aug 2019 19:17:34 +0000
Message-ID: <52939.rc315860059@nixpkgs.nixlore.dev>
In-Reply-To: <52939.rc315858831@nixpkgs.nixlore.dev>
References: <52939@nixpkgs.nixlore.dev> <52939.rc315858831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52939#discussion_r315860059
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crc32c/default.nix b/pkgs/development/python-modules/crc32c/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ICRAR";
> +    repo = "crc32c";
> +    rev = "v${version}";
> +    sha256 = "0c3wwxwkm7ax6lw5w053iw16izaqd6fq6j5185fnv8mg6liflaad";
> +  };
> +
> +  checkInputs = [ ];

@mmahut , right, removed.
