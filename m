From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gin-config: init
Date: Thu, 08 Nov 2018 17:09:33 +0000
Message-ID: <49676.rc231983799@nixpkgs.nixlore.dev>
In-Reply-To: <49676.rc231968908@nixpkgs.nixlore.dev>
References: <49676@nixpkgs.nixlore.dev> <49676.rc231968908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49676#discussion_r231983799
X-GitHub-Login: Ma27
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

you're right, sorry, missed that during my review :/
