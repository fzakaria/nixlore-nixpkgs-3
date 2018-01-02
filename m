From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add the python package 'us' and update 'jellyfish'
Date: Tue, 02 Jan 2018 17:06:32 +0000
Message-ID: <33334.rc159269277@nixpkgs.nixlore.dev>
In-Reply-To: <33334.rc159267476@nixpkgs.nixlore.dev>
References: <33334@nixpkgs.nixlore.dev> <33334.rc159267476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33334#discussion_r159269277
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/us/default.nix b/pkgs/development/python-modules/us/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, stdenv
> +, jellyfish
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "us";
> +  version = "1.0.0";
> +  name = "${pname}-${version}";

Done
