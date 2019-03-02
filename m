From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pykeepass: fix build
Date: Sat, 02 Mar 2019 09:22:32 +0000
Message-ID: <56675.rc261820444@nixpkgs.nixlore.dev>
In-Reply-To: <56675.patch.80b6892362c7@nixpkgs.nixlore.dev>
References: <56675@nixpkgs.nixlore.dev> <56675.patch.80b6892362c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56675#discussion_r261820444
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pykeepass/default.nix b/pkgs/development/python-modules/pykeepass/default.nix
> @@ -15,6 +16,7 @@ buildPythonPackage rec {
>    propagatedBuildInputs = [
>      lxml pycryptodome construct
>      argon2_cffi dateutil enum34

`enum34` seems to have been removed
