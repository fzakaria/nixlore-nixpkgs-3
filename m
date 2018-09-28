From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django-raster: Improve django version support
Date: Fri, 28 Sep 2018 18:20:38 +0000
Message-ID: <47484.c425523942@nixpkgs.nixlore.dev>
In-Reply-To: <47484@nixpkgs.nixlore.dev>
References: <47484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47484#issuecomment-425523942
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47484&attempt_id=36d1bd67-e3f8-4b59-bb7e-15808f588cd8)

The following builds were skipped because they don't evaluate on aarch64-linux: django-raster

Partial log (click to expand)
```
Cannot nix-instantiate `django-raster' because:
error: attribute 'django-raster' in selection path 'django-raster' not found

```
