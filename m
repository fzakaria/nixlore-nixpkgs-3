From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxcnc: module init
Date: Sat, 13 Jun 2026 22:06:31 +0000
Message-ID: <513364.rc3408674281@nixpkgs.nixlore.dev>
In-Reply-To: <513364.patch.fac049f32561@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev> <513364.patch.fac049f32561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r3408674281
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260613220631.rwqki688-lZ5INsfpiQRRqnsiDvm6SeZqwyFQs-mLic@z>

> diff --git a/nixos/modules/programs/linuxcnc.nix b/nixos/modules/programs/linuxcnc.nix
> @@ -0,0 +1,50 @@
> [...]
> +  config,
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +
> +let
> +  cfg = config.programs.${moduleName};

```suggestion
  cfg = config.programs.linuxcnc;
```
