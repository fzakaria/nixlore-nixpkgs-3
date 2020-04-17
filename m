From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kio-gdrive: init at version 1.2.7
Date: Fri, 17 Apr 2020 07:39:20 +0000
Message-ID: <70754.rc410046442@nixpkgs.nixlore.dev>
In-Reply-To: <70754.patch.318ed2f5ae2d@nixpkgs.nixlore.dev>
References: <70754@nixpkgs.nixlore.dev> <70754.patch.318ed2f5ae2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70754#discussion_r410046442
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/signon-ui/default.nix b/pkgs/development/libraries/signon-ui/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  PKG_CONFIG_PATH="${accounts-qt}/lib/pkgconfig";
> +
> +  preConfigure = ''
> +    # Do not install tests
> +    echo 'INSTALLS =' >>tests/unit/tst_inactivity_timer.pro
> +    echo 'INSTALLS =' >>tests/unit/tst_signon_ui.pro
> +#    sed -i -e 's/accounts-qt5/accounts-qt/g' src/signon-ui.pro

Same here, regaring commented lines.
