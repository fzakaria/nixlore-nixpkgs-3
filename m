From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pysolfc: 2.6.4 -> 2.8.0
Date: Tue, 24 Mar 2020 18:17:28 +0000
Message-ID: <82183.rc397366102@nixpkgs.nixlore.dev>
In-Reply-To: <82183.patch.98358f42bdc1@nixpkgs.nixlore.dev>
References: <82183@nixpkgs.nixlore.dev> <82183.patch.98358f42bdc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82183#discussion_r397366102
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysol_cards/default.nix b/pkgs/development/python-modules/pysol_cards/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchPypi, python }:
> +
> +python.pkgs.buildPythonPackage rec {

```suggestion
buildPythonPackage rec {
```
