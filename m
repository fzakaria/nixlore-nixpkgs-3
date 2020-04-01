From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Wed, 01 Apr 2020 23:26:09 +0000
Message-ID: <61253.rc401967388@nixpkgs.nixlore.dev>
In-Reply-To: <61253.rc399695840@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.rc399695840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r401967388
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deeplabcut/default.nix b/pkgs/development/python-modules/deeplabcut/default.nix
> @@ -0,0 +1,131 @@
> [...]
> +, wheel
> +, wxPython_4_0
> +, xvfb_run
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "deeplabcut";
> +  version = "2.1.6";

bumped!
