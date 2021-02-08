From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-runners: init at 0c0b369
Date: Mon, 08 Feb 2021 08:56:27 +0000
Message-ID: <84068.rc571873048@nixpkgs.nixlore.dev>
In-Reply-To: <84068.patch.1547fedce04c@nixpkgs.nixlore.dev>
References: <84068@nixpkgs.nixlore.dev> <84068.patch.1547fedce04c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84068#discussion_r571873048
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/scala-runners/default.nix b/pkgs/development/compilers/scala-runners/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, lib, fetchFromGitHub, jre, coursier }:
> +
> +let
> +in stdenv.mkDerivation rec {
> +  name = "scala-runners";

```suggestion
  pname = "scala-runners";
  version = "unstable-2020-02-02"
```
