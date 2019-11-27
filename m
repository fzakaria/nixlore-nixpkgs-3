From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zenpower: init at 0.1.5
Date: Wed, 27 Nov 2019 18:45:19 +0000
Message-ID: <73814.rc351446735@nixpkgs.nixlore.dev>
In-Reply-To: <73814.patch.93c5503c2e3f@nixpkgs.nixlore.dev>
References: <73814@nixpkgs.nixlore.dev> <73814.patch.93c5503c2e3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73814#discussion_r351446735
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zenpower/default.nix b/pkgs/os-specific/linux/zenpower/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, kernel, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  name = "zenpower";

```suggestion
  pname = "zenpower";
```
