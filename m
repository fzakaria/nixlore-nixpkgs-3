From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] string-machine: init at unstable-2020-01-20
Date: Thu, 28 Nov 2019 20:36:54 +0000
Message-ID: <74041.rc351922011@nixpkgs.nixlore.dev>
In-Reply-To: <74041.patch.2190500bb329@nixpkgs.nixlore.dev>
References: <74041@nixpkgs.nixlore.dev> <74041.patch.2190500bb329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74041#discussion_r351922011
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/string-machine/default.nix b/pkgs/applications/audio/string-machine/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, fetchFromGitHub, boost, cairo, lv2, pkgconfig }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "string-machine";
> +  version = "unstable-12-11-2019";

```suggestion
  version = "unstable-2019-11-12";
```
