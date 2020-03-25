From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hercules: init at 3.13 (attempt 2)
Date: Wed, 25 Mar 2020 17:12:52 +0000
Message-ID: <79069.rc398026827@nixpkgs.nixlore.dev>
In-Reply-To: <79069.patch.64cafe89e6b9@nixpkgs.nixlore.dev>
References: <79069@nixpkgs.nixlore.dev> <79069.patch.64cafe89e6b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79069#discussion_r398026827
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/hercules/default.nix b/pkgs/applications/virtualization/hercules/default.nix
> @@ -0,0 +1,18 @@
> +{ stdenv, fetchurl, zlib, bzip2, pcre }:

These aren't being used 
```suggestion
{ stdenv, fetchurl }:
```
