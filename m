From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.tensorflow: 1.11 -> 1.13.1
Date: Mon, 04 Mar 2019 09:09:28 +0000
Message-ID: <56669.rc261971126@nixpkgs.nixlore.dev>
In-Reply-To: <56669.patch.e5ea929fac03@nixpkgs.nixlore.dev>
References: <56669@nixpkgs.nixlore.dev> <56669.patch.e5ea929fac03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56669#discussion_r261971126
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-tensorboard/default.nix b/pkgs/development/python-modules/tensorflow-tensorboard/default.nix
> @@ -22,13 +23,15 @@ buildPythonPackage rec {
>      format = "wheel";
>    } // (if isPy3k then {
>      python = "py3";
> -    sha256 = "1nkd37zq9mk0gc9x6d4x8whahbx2cn0wl94lir3g1pibdzx9hc4v";
> +    sha256 = "19ixs811ndx8qh72dif0ywjss3rv7pf1khsgg6rvfjb9nw8wgjc2";
>    } else {
>      python = "py2";
>      sha256 = "1mkyb5gn952i4s7fmc9ay4yh74ysrqbiqna6dl1qmahjpbaavbf5";

This should have been updated too. The python2 hash is wrong now.
