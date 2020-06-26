From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] added pythonPackages.tensorboardX
Date: Fri, 26 Jun 2020 10:01:56 +0000
Message-ID: <52939.rc446090459@nixpkgs.nixlore.dev>
In-Reply-To: <52939.patch.0c5e60202961@nixpkgs.nixlore.dev>
References: <52939@nixpkgs.nixlore.dev> <52939.patch.0c5e60202961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52939#discussion_r446090459
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorboardx/default.nix b/pkgs/development/python-modules/tensorboardx/default.nix
> @@ -0,0 +1,30 @@
> +{boto3, buildPythonPackage, crc32c, fetchFromGitHub, lib, matplotlib, moto, numpy, pillow, pytorch, protobuf, six, pytest, tensorflow-tensorboard, torchvision }:

Can you wrap this line? It is quite a bit too long to properly read on GitHub.
