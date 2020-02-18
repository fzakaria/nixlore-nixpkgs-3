From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] package etesync-dav
Date: Tue, 18 Feb 2020 21:52:59 +0000
Message-ID: <76886.rc380957558@nixpkgs.nixlore.dev>
In-Reply-To: <76886.patch.1c0b00e2d1bd@nixpkgs.nixlore.dev>
References: <76886@nixpkgs.nixlore.dev> <76886.patch.1c0b00e2d1bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76886#discussion_r380957558
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/etesync-dav/default.nix b/pkgs/applications/misc/etesync-dav/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, callPackage, python3Packages, radicale2 }:

I'm pretty new to NixOS, but had been packaging this myself until I came across your PR. Looks good! :+1:

One small thing: it seems like `callPackage` isn't used here
 
```suggestion
{ lib, python3Packages, radicale2 }:
```
