From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/programs/kopia: init
Date: Sat, 25 Jul 2026 16:00:32 +0000
Message-ID: <516018.rc3650470963@nixpkgs.nixlore.dev>
In-Reply-To: <516018.patch.d509e59ab30d@nixpkgs.nixlore.dev>
References: <516018@nixpkgs.nixlore.dev> <516018.patch.d509e59ab30d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516018#discussion_r3650470963
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260725160032.abVWzEkOWyTMfSflcUhEmW6hvzaodU169PEc1-8JvEg@z>

> diff --git a/nixos/modules/programs/kopia.nix b/nixos/modules/programs/kopia.nix
> @@ -0,0 +1,96 @@
> [...]
> +      enable = lib.mkEnableOption "KopiaUI, the Electron-based GUI for kopia";
> +
> +      package = lib.mkPackageOption pkgs "kopia-ui" { };
> +    };
> +  };
> +
> +  config =
> +    let

Normally we put those in a let in above options to keep the intendation lower.
