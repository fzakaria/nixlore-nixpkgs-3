From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.seabreeze: init at 0.6.0
Date: Wed, 08 May 2019 04:55:34 +0000
Message-ID: <61047.rc281912882@nixpkgs.nixlore.dev>
In-Reply-To: <61047.rc281835148@nixpkgs.nixlore.dev>
References: <61047@nixpkgs.nixlore.dev> <61047.rc281835148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61047#discussion_r281912882
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/seabreeze/default.nix b/pkgs/development/python-modules/seabreeze/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  propagatedBuildInputs = [ python3Packages.pyusb python3Packages.numpy ];
> +
> +  setupPyBuildFlags = [ "--without-cseabreeze" ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/ap--/python-seabreeze";
> +    description = "A python library to access Ocean Optics spectrometers";
> +    maintainers = [];

no thanks
