From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generators: init at 1.0.0
Date: Sat, 31 Aug 2019 09:40:47 +0000
Message-ID: <67820.rc319718055@nixpkgs.nixlore.dev>
In-Reply-To: <67820.patch.66ed329b9940@nixpkgs.nixlore.dev>
References: <67820@nixpkgs.nixlore.dev> <67820.patch.66ed329b9940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67820#discussion_r319718055
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-generators/default.nix b/pkgs/tools/nix/nixos-generators/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, lib, fetchFromGitHub, makeWrapper, coreutils, jq, findutils, nix  }:
> +
> +stdenv.mkDerivation {
> +  name = "nixos-generators";

```suggestion
  pname = "nixos-generators";
  version = "1.0.0";
```
