From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semver-tool: init at 2.1.0
Date: Sun, 31 Mar 2019 01:13:06 +0000
Message-ID: <58581.rc270646597@nixpkgs.nixlore.dev>
In-Reply-To: <58581.patch.98c22f2d03a6@nixpkgs.nixlore.dev>
References: <58581@nixpkgs.nixlore.dev> <58581.patch.98c22f2d03a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58581#discussion_r270646597
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/semver-tool/default.nix b/pkgs/development/tools/misc/semver-tool/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, lib, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  name = "semver-tool-${version}";

```suggestion
  pname = "semver-tool";
```
