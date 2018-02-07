From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinput-gestures: init at 2.32
Date: Wed, 07 Feb 2018 09:57:00 +0000
Message-ID: <34687.rc166567543@nixpkgs.nixlore.dev>
In-Reply-To: <34687.patch.cf5a17ed96a1@nixpkgs.nixlore.dev>
References: <34687@nixpkgs.nixlore.dev> <34687.patch.cf5a17ed96a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34687#discussion_r166567543
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/libinput-gestures/default.nix b/pkgs/tools/inputmethods/libinput-gestures/default.nix
> @@ -0,0 +1,35 @@
> +{lib, stdenv, fetchFromGitHub, bash, fakeroot, libinput, xdotool, makeWrapper}:

1. You don't need ```bash``` as you can use ```stdenv.shell```
2. Please add space after ```{``` and before ```}```.
