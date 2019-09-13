From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-du: 0.3.0 -> master
Date: Fri, 13 Sep 2019 18:03:32 +0000
Message-ID: <68694.rc324305091@nixpkgs.nixlore.dev>
In-Reply-To: <68694.patch.050646af126f@nixpkgs.nixlore.dev>
References: <68694@nixpkgs.nixlore.dev> <68694.patch.050646af126f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68694#discussion_r324305091
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-du/default.nix b/pkgs/tools/package-management/nix-du/default.nix
> @@ -1,13 +1,13 @@
>  { stdenv, fetchFromGitHub, rustPlatform, nix, boost, graphviz, darwin }:
>  rustPlatform.buildRustPackage rec {
>    pname = "nix-du";
> -  version = "0.3.0";
> +  version = "0.3.0-git-master";

Since this no longer follows a release, please use the `unstable-YYYY-MM-DD` format of when the commit was applied
```suggestion
  version = "unstable-2019-07-15";
```
