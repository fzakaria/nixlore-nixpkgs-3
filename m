From: "aborsu" <aborsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.oauthenticator & dependencies
Date: Mon, 22 Jan 2018 16:58:58 +0000
Message-ID: <34079.rc163000414@nixpkgs.nixlore.dev>
In-Reply-To: <34079.patch.a67f4753eae5@nixpkgs.nixlore.dev>
References: <34079@nixpkgs.nixlore.dev> <34079.patch.a67f4753eae5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34079#discussion_r163000414
X-GitHub-Login: aborsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/globus-sdk/default.nix b/pkgs/development/python-modules/globus-sdk/default.nix
> @@ -0,0 +1,31 @@
> +{ lib
> +, python

Do you need python?
You already have buildPythonPackage
