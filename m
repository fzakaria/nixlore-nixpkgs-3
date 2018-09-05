From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.block-io: init at 1.1.8
Date: Wed, 05 Sep 2018 20:27:38 +0000
Message-ID: <42619.rc215414465@nixpkgs.nixlore.dev>
In-Reply-To: <42619.rc208981636@nixpkgs.nixlore.dev>
References: <42619@nixpkgs.nixlore.dev> <42619.rc208981636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42619#discussion_r215414465
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/base58/default.nix b/pkgs/development/python-modules/base58/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = "base58";
> +    rev = "871dbe14fe8e9675ef262a5e06fbf3874562a28c";
> +    sha256 = "0f8isdpvbgw0sqn9bj7hk47y8akpvdl8sn6rkszla0xb92ywj0f6";
> +  };
> +
> +  buildInputs = [ pytest pytestpep8 pytestflakes pytestcov pyhamcrest ];
> +  checkPhase = ''
> +    pytest --pep8 --flakes --cov=base58

done
