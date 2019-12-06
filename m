From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mandelbulber: init at 2.20
Date: Fri, 06 Dec 2019 00:18:15 +0000
Message-ID: <66390.rc354613307@nixpkgs.nixlore.dev>
In-Reply-To: <66390.r327932769@nixpkgs.nixlore.dev>
References: <66390@nixpkgs.nixlore.dev> <66390.r327932769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66390#discussion_r354613307
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/mandelbulber2/default.nix b/pkgs/applications/graphics/mandelbulber2/default.nix
> @@ -0,0 +1,38 @@
> +{ lib, mkDerivation, fetchFromGitHub, libpng, gsl, libsndfile, lzo,

```suggestion
{ lib
, mkDerivation
, fetchFromGitHub
, libpng
, gsl
, libsndfile
, lzo,
```

is more diff-friendly. See nixpkgs-fmt.
