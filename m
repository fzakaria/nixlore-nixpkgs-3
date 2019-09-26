From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solo-python: init at 0.0.15
Date: Thu, 26 Sep 2019 09:07:03 +0000
Message-ID: <69433.rc328512122@nixpkgs.nixlore.dev>
In-Reply-To: <69433.rc328391544@nixpkgs.nixlore.dev>
References: <69433@nixpkgs.nixlore.dev> <69433.rc328391544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69433#discussion_r328512122
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/solo-python/default.nix b/pkgs/development/python-modules/solo-python/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  # Try "nix_run_setup --help" for help.
> +  #
> +  # Error: No such command "test".
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Python tool and library for SoloKeys";
> +    homepage = https://github.com/solokeys/solo-python;

Hah, I did this a few years a ago and my reviewer asked me to remove the double ticks :laughing:
