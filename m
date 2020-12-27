From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gdub: init at 0.2.0
Date: Sun, 27 Dec 2020 19:31:23 +0000
Message-ID: <82989.rc549155239@nixpkgs.nixlore.dev>
In-Reply-To: <82989.patch.ca3db4d76c5d@nixpkgs.nixlore.dev>
References: <82989@nixpkgs.nixlore.dev> <82989.patch.ca3db4d76c5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82989#discussion_r549155239
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gdub/default.nix b/pkgs/development/tools/build-managers/gdub/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, fetchFromGitHub, makeWrapper, ... }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "gdub";
> +  version = "0.2.0";
> +
> +  nativeBuildInputs = [ makeWrapper ];

```suggestion
```
