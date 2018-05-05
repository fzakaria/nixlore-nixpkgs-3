From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformio: add git to chroot so it is usable by platformio command
Date: Sat, 05 May 2018 06:45:01 +0000
Message-ID: <39998.rc186254527@nixpkgs.nixlore.dev>
In-Reply-To: <39998.rc186254395@nixpkgs.nixlore.dev>
References: <39998@nixpkgs.nixlore.dev> <39998.rc186254395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39998#discussion_r186254527
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/arduino/platformio/chrootenv.nix b/pkgs/development/arduino/platformio/chrootenv.nix
> @@ -25,6 +25,7 @@ let
>        setuptools
>        pip
>        bottle
> +      git

ya i put in wrong place i repushed it correctly
