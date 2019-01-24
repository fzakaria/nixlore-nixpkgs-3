From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Security Update: pythonPackages.python-gnupg: 0.4.3 -> 0.4.4
Date: Thu, 24 Jan 2019 21:16:09 +0000
Message-ID: <54553.rc250779729@nixpkgs.nixlore.dev>
In-Reply-To: <54553.patch.026ec75df522@nixpkgs.nixlore.dev>
References: <54553@nixpkgs.nixlore.dev> <54553.patch.026ec75df522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54553#discussion_r250779729
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-gnupg/default.nix b/pkgs/development/python-modules/python-gnupg/default.nix
> @@ -3,11 +3,11 @@
>  buildPythonPackage rec {
>    name    = "${pname}-${version}";

Remove this line.
