From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.toggl-cli: init at 2.1.0 (and its dependencies)
Date: Sun, 16 Jun 2019 19:01:50 +0000
Message-ID: <63092.rc294096396@nixpkgs.nixlore.dev>
In-Reply-To: <63092.patch.2088b61ffb7e@nixpkgs.nixlore.dev>
References: <63092@nixpkgs.nixlore.dev> <63092.patch.2088b61ffb7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63092#discussion_r294096396
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ptable/default.nix b/pkgs/development/python-modules/ptable/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, buildPythonPackage, fetchFromGitHub }:
> +
> +buildPythonPackage rec {
> +  pname = "ptable";
> +  version = "unstable-2019-06-14";
> +
> +  src = fetchFromGitHub {

```suggestion
  # https://github.com/kxxoling/PTable/issues/27
  src = fetchFromGitHub {
```
