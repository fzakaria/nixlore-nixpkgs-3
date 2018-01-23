From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] home-assistant: init at 0.62.1
Date: Tue, 23 Jan 2018 16:12:50 +0000
Message-ID: <34188.rc163293756@nixpkgs.nixlore.dev>
In-Reply-To: <34188.patch.ab02f5400e02@nixpkgs.nixlore.dev>
References: <34188@nixpkgs.nixlore.dev> <34188.patch.ab02f5400e02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34188#discussion_r163293756
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astral/default.nix b/pkgs/development/python-modules/astral/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, buildPythonPackage, fetchPypi, pytz, pytest }:
> +
> +buildPythonPackage rec {
> +  pname = "astral";
> +  version = "1.4";
> +  name  = "${pname}-${version}";

no name
