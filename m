From: "WhittlesJr" <WhittlesJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.easysnmp: init at 0.2.5; python3Packages.poster3: init at 0.8.1
Date: Mon, 19 Aug 2019 18:46:59 +0000
Message-ID: <66645.rc315358021@nixpkgs.nixlore.dev>
In-Reply-To: <66645.rc314394626@nixpkgs.nixlore.dev>
References: <66645@nixpkgs.nixlore.dev> <66645.rc314394626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66645#discussion_r315358021
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/poster3/default.nix b/pkgs/development/python-modules/poster3/default.nix
> @@ -0,0 +1,40 @@
> +{ lib
> +, pkgs
> +, buildPythonPackage
> +, fetchPypi
> +, python

This is needed for accessing python.sitePackages. I see this done in a lot of other packages too. Is there a more preferred way?
