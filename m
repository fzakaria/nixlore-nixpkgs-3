From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add some Guile packages
Date: Tue, 29 Dec 2020 04:22:37 +0000
Message-ID: <79650.rc549562843@nixpkgs.nixlore.dev>
In-Reply-To: <79650.patch.67cc18f20cb7@nixpkgs.nixlore.dev>
References: <79650@nixpkgs.nixlore.dev> <79650.patch.67cc18f20cb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79650#discussion_r549562843
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-git/default.nix b/pkgs/development/guile-modules/guile-git/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchFromGitLab, autoreconfHook, pkgconfig, texinfo

```suggestion
{ stdenv, fetchFromGitLab, autoreconfHook, pkg.config, texinfo
```
