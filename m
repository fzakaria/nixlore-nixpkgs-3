From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] added pythonPackages.tensorboardX
Date: Tue, 13 Aug 2019 12:33:57 +0000
Message-ID: <52939.rc313370135@nixpkgs.nixlore.dev>
In-Reply-To: <52939.patch.0c5e60202961@nixpkgs.nixlore.dev>
References: <52939@nixpkgs.nixlore.dev> <52939.patch.0c5e60202961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52939#discussion_r313370135
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorboardx/default.nix b/pkgs/development/python-modules/tensorboardx/default.nix
> @@ -0,0 +1,28 @@
> +{lib, fetchFromGitHub, buildPythonPackage, matplotlib, numpy, pillow, pytorch, protobuf, six, pytest, torchvision }:
> +
> +buildPythonPackage rec {
> +  pname = "tensorboardx";
> +  version = "1.6";

Can we update this to the latest version?
