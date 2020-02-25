From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] breezy: init at 3.0.2
Date: Tue, 25 Feb 2020 02:26:18 +0000
Message-ID: <80808.rc383625783@nixpkgs.nixlore.dev>
In-Reply-To: <80808.patch.0535bae51d81@nixpkgs.nixlore.dev>
References: <80808@nixpkgs.nixlore.dev> <80808.patch.0535bae51d81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80808#discussion_r383625783
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/breezy/default.nix b/pkgs/development/python-modules/breezy/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, buildPythonPackage, fetchPypi, configobj, six, fastimport, dulwich, launchpadlib, testtools }:

Can you break this line? Ideally one variable per line to make diffs more readable.
