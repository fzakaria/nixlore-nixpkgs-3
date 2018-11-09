From: "jethrokuan" <jethrokuan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gin-config: init
Date: Fri, 09 Nov 2018 00:01:43 +0000
Message-ID: <49676.rc232104444@nixpkgs.nixlore.dev>
In-Reply-To: <49676.rc231968908@nixpkgs.nixlore.dev>
References: <49676@nixpkgs.nixlore.dev> <49676.rc231968908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49676#discussion_r232104444
X-GitHub-Login: jethrokuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gin-config/default.nix b/pkgs/development/python-modules/gin-config/default.nix
> @@ -0,0 +1,30 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, six
> +, enum34
> +, absl-py
> +, tensorflow
> +, withTensorflow ? true

I made changes to the derivation based on what I _think_ you mean, hope it's correct!
