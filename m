From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.rotate-backups: init at 6.0
Date: Wed, 24 Jul 2019 07:57:37 +0000
Message-ID: <64989.rc306674642@nixpkgs.nixlore.dev>
In-Reply-To: <64989.patch.531422ab4a92@nixpkgs.nixlore.dev>
References: <64989@nixpkgs.nixlore.dev> <64989.patch.531422ab4a92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64989#discussion_r306674642
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/naturalsort/default.nix b/pkgs/development/python-modules/naturalsort/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    owner  = "xolox";
> +    repo   = "python-naturalsort";
> +    rev    = version;
> +    sha256 = "0w43vlddzh97hffnvxp2zkrns9qyirx5g8ijxnxkbx1c4b4gq5ih";
> +  };
> +
> +  meta = with lib; {
> +    description = "https://github.com/xolox/python-naturalsort";

This doesn't look like a description.
