From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] secretstorage init at version 2.3.1
Date: Sun, 03 Sep 2017 03:03:55 +0000
Message-ID: <28916.rc136707336@nixpkgs.nixlore.dev>
In-Reply-To: <28916.rc136707277@nixpkgs.nixlore.dev>
References: <28916@nixpkgs.nixlore.dev> <28916.rc136707277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28916#discussion_r136707336
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/secretstorage/default.nix b/pkgs/development/python-modules/secretstorage/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sha256 = "1xs35ywqxxriwhm79kvivad0hszcm4ah29v34vbshlqvc66qr171";
> +  };
> +
> +  postPatch = "patchShebangs .";
> +  propagatedBuildInputs = [ dbus-python cryptography ];
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {

not really. I am not proficient with nixos nor I am knowledgeable about dbus/keyring stuff. If it's mandatory, I can put myself as a best effort thing.
