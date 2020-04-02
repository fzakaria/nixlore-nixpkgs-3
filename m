From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] guix: init at 1.1.0
Date: Thu, 02 Apr 2020 03:03:17 +0000
Message-ID: <84004.rc402025755@nixpkgs.nixlore.dev>
In-Reply-To: <84004.patch.6bf2ed0d2bde@nixpkgs.nixlore.dev>
References: <84004@nixpkgs.nixlore.dev> <84004.patch.6bf2ed0d2bde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84004#discussion_r402025755
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-ssh/default.nix b/pkgs/development/guile-modules/guile-ssh/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchurl, guile, libssh
> +, autoreconfHook, libtool, pkgconfig, texinfo, which
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "${pname}-${version}";

```suggestion
```
