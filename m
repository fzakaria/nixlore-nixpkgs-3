From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tyrquake: init at 0-unstable-2026-05-19
Date: Fri, 01 Jan 2027 04:28:08 +0000
Message-ID: <524934.rc5114653816@nixpkgs.nixlore.dev>
In-Reply-To: <524934.patch.06a9e3d745e1@nixpkgs.nixlore.dev>
References: <524934@nixpkgs.nixlore.dev> <524934.patch.06a9e3d745e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524934#discussion_r5114653816
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/libretro/cores/tyrquake.nix b/pkgs/applications/emulators/libretro/cores/tyrquake.nix
> @@ -0,0 +1,24 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  mkLibretroCore,
> +}:
> +mkLibretroCore {
> +  core = "tyrquake";
> +  version = "0-unstalble-2026-05-19";

```suggestion
  version = "0-unstable-2026-05-19";
```
