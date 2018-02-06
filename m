From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytest-cram: 0.1.1 -> 0.2.0
Date: Tue, 06 Feb 2018 19:48:42 +0000
Message-ID: <34678.rc166422861@nixpkgs.nixlore.dev>
In-Reply-To: <34678.patch.44509195e5b9@nixpkgs.nixlore.dev>
References: <34678@nixpkgs.nixlore.dev> <34678.patch.44509195e5b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34678#discussion_r166422861
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-cram/default.nix b/pkgs/development/python-modules/pytest-cram/default.nix
> @@ -2,15 +2,16 @@
>  
>  buildPythonPackage rec {
>    name = "${pname}-${version}";

Please get rid of the `name` attribute. It isn't needed anymore for `buildPython*`.
