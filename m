From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.trezor: 0.11.3 -> 0.11.4 and pythonPackages.shamir-mnemonic: init at 0.1.0
Date: Wed, 31 Jul 2019 18:08:46 +0000
Message-ID: <65683.rc309359907@nixpkgs.nixlore.dev>
In-Reply-To: <65683.patch.68b647a3b6fc@nixpkgs.nixlore.dev>
References: <65683@nixpkgs.nixlore.dev> <65683.patch.68b647a3b6fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65683#discussion_r309359907
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shamir-mnemonic/default.nix b/pkgs/development/python-modules/shamir-mnemonic/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +    sha256 = "1cc08d276e05b13cd32bd3b0c5d1cb6c30254e0086e0f6857ec106d4cceff121";
> +  };
> +
> +  propagatedBuildInputs = [ click colorama ];
> +
> +  meta = {
> +    description = "Reference implementation of SLIP-0039";
> +    homepage = https://github.com/trezor/python-shamir-mnemonic;

Please use quoted url.
