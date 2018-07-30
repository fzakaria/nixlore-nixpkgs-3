From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fluent-logger: init at 0.9.3
Date: Mon, 30 Jul 2018 18:37:47 +0000
Message-ID: <44236.rc206278246@nixpkgs.nixlore.dev>
In-Reply-To: <44236.patch.a32ba6651bdc@nixpkgs.nixlore.dev>
References: <44236@nixpkgs.nixlore.dev> <44236.patch.a32ba6651bdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44236#discussion_r206278246
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fluent-logger/default.nix b/pkgs/development/python-modules/fluent-logger/default.nix
> @@ -0,0 +1,20 @@
> +{ pkgs, lib, buildPythonPackage, fetchPypi, msgpack }:

no pkgs
