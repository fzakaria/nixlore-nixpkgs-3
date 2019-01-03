From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] added pythonPackages.tensorboardX
Date: Thu, 03 Jan 2019 08:28:11 +0000
Message-ID: <52939.rc244932281@nixpkgs.nixlore.dev>
In-Reply-To: <52939.r188925331@nixpkgs.nixlore.dev>
References: <52939@nixpkgs.nixlore.dev> <52939.r188925331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52939#discussion_r244932281
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorboardX/default.nix b/pkgs/development/python-modules/tensorboardX/default.nix
> @@ -0,0 +1,27 @@
> +{lib, fetchFromGitHub, buildPythonPackage, numpy, protobuf, six, pytest, }:
> +
> +buildPythonPackage rec {
> +  pname = "tensorboardX";
> +  rev = "v1.2";
> +  name = "${pname}-${rev}";

drop
