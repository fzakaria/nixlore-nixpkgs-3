From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.limnoria: Add optional dependencies and enable tests
Date: Sat, 28 Nov 2020 05:37:26 +0000
Message-ID: <84989.rc531901447@nixpkgs.nixlore.dev>
In-Reply-To: <84989.patch.4eb11fee51fd@nixpkgs.nixlore.dev>
References: <84989@nixpkgs.nixlore.dev> <84989.patch.4eb11fee51fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84989#discussion_r531901447
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/limnoria/default.nix b/pkgs/development/python-modules/limnoria/default.nix
> @@ -2,6 +2,15 @@
>  , buildPythonPackage
>  , fetchPypi
>  , pkgs

While we are at it. Can you please remove the pkg input?
