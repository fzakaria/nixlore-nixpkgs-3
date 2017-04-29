From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] 3to2: init at 1.1.1
Date: Sat, 29 Apr 2017 20:34:48 +0000
Message-ID: <25202.rc114061298@nixpkgs.nixlore.dev>
In-Reply-To: <25202.rc113117919@nixpkgs.nixlore.dev>
References: <25202@nixpkgs.nixlore.dev> <25202.rc113117919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25202#discussion_r114061298
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/3to2/default.nix b/pkgs/development/python-modules/3to2/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "3to2";
> +  version = "1.1.1";
> +  name = "${pname}-${version}";
> +
> +  src = fetchurl {

@FRidh Or just allow to override the default from `tar.gz` to `zip` by the package author. This is how it is done in OpenEmbedded.
