From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansicolor: init at 0.2.4
Date: Sun, 05 Feb 2017 12:37:37 +0000
Message-ID: <22462.rc99488221@nixpkgs.nixlore.dev>
In-Reply-To: <22462.patch.102e4eed6f82@nixpkgs.nixlore.dev>
References: <22462@nixpkgs.nixlore.dev> <22462.patch.102e4eed6f82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22462#discussion_r99488221
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -152,6 +152,32 @@ in {
> [...]
> +    checkPhase = ''
> +      py.test
> +    '';
> +
> +    meta = {
> +      homepage = "https://github.com/numerodix/ansicolor/";
> +      description = "A library to produce ansi color output and colored highlighting and diffing";
> +      license = "apache";

`licenses.asl20` is Apache License 2.0.
