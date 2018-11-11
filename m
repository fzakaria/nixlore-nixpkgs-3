From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set major updates
Date: Sun, 11 Nov 2018 13:52:12 +0000
Message-ID: <49741.rc232488787@nixpkgs.nixlore.dev>
In-Reply-To: <49741@nixpkgs.nixlore.dev>
References: <49741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49741#discussion_r232488787
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shippai/default.nix b/pkgs/development/python-modules/shippai/default.nix
> @@ -3,11 +3,11 @@
>  buildPythonPackage rec {
>    pname = "shippai";
>    # Please make sure that vdirsyncer still builds if you update this package.
> -  version = "0.2.4";

Does vdirsyncer still build?
