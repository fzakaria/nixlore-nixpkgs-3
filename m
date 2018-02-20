From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cram: fix tests
Date: Tue, 20 Feb 2018 19:57:02 +0000
Message-ID: <35191.rc169440603@nixpkgs.nixlore.dev>
In-Reply-To: <35191.patch.3fb355031bb7@nixpkgs.nixlore.dev>
References: <35191@nixpkgs.nixlore.dev> <35191.patch.3fb355031bb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35191#discussion_r169440603
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cram/default.nix b/pkgs/development/python-modules/cram/default.nix
> @@ -1,32 +1,24 @@
>  {stdenv, lib, buildPythonPackage, fetchPypi, coverage, bash, which, writeText}:

Perhaps remove `coverage` here too so it's a bit cleaner?
