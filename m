From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.seabreeze: init at 0.6.0
Date: Mon, 06 May 2019 12:48:33 +0000
Message-ID: <61047.rc281170216@nixpkgs.nixlore.dev>
In-Reply-To: <61047.patch.cb4ff8c8835b@nixpkgs.nixlore.dev>
References: <61047@nixpkgs.nixlore.dev> <61047.patch.cb4ff8c8835b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61047#discussion_r281170216
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/seabreeze/default.nix b/pkgs/development/python-modules/seabreeze/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  setupPyBuildFlags = [ "--without-cseabreeze" ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/ap--/python-seabreeze;
> +    description = "A python library to access Ocean Optics spectrometers";
> +    license = licenses.mit;
> +  };

Do you want to add yourself as a maintainer?
They haven't pushed any new commits for a year, but maybe it's not dead yet.
