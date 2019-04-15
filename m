From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.weasyprint: init at 45
Date: Mon, 15 Apr 2019 14:55:13 +0000
Message-ID: <57377.rc275401751@nixpkgs.nixlore.dev>
In-Reply-To: <57377.rc275316947@nixpkgs.nixlore.dev>
References: <57377@nixpkgs.nixlore.dev> <57377.rc275316947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57377#discussion_r275401751
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  checkInputs = [ pytest pytestrunner pytest-isort pytest-flake8 pytestcov ];
> +
> +  FONTCONFIG_FILE = "${fontconfig.out}/etc/fonts/fonts.conf";
> +  FONTCONFIG_PATH = "${fontconfig.out}/etc/fonts/";
> +
> +  buildInputs = [ glibcLocales ];
> +  LC_ALL="en_US.UTF-8";

Thanks for your feedback, I've removed them!
