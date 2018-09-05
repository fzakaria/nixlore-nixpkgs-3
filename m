From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.block-io: init at 1.1.8
Date: Wed, 05 Sep 2018 20:27:46 +0000
Message-ID: <42619.rc215414520@nixpkgs.nixlore.dev>
In-Reply-To: <42619.rc199073134@nixpkgs.nixlore.dev>
References: <42619@nixpkgs.nixlore.dev> <42619.rc199073134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42619#discussion_r215414520
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/block-io/default.nix b/pkgs/development/python-modules/block-io/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1sycnwpbhmzr487sc4cgj5nxvpzmn29ii122lm82avyfbbghz7g1";
> +  };
> +
> +  patches = [
> +    ./patch-pycrypto

done
