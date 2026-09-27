From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ds4: init at 0-unstable-2026-09-16
Date: Sun, 27 Sep 2026 14:10:57 +0000
Message-ID: <565378.rc4115645577@nixpkgs.nixlore.dev>
In-Reply-To: <565378.patch.41061e34db1a@nixpkgs.nixlore.dev>
References: <565378@nixpkgs.nixlore.dev> <565378.patch.41061e34db1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565378#discussion_r4115645577
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260927141057.jWp3gbA1A_o093_X9n0oxZVG3cm3Qe7WgjNkQACW0-I@z>

> diff --git a/nixos/modules/services/misc/ds4.nix b/nixos/modules/services/misc/ds4.nix
> @@ -0,0 +1,320 @@
> [...]
> +
> +    # Ensure the ds4 package is available in the system closure (for manual use).
> +    environment.systemPackages = [ cfg.package ];
> +
> +    systemd.services.ds4-server = {
> +      description = "ds4-server — DwarfStar local inference HTTP API";
> +      documentation = [
> +        "https://github.com/antirez/ds4"

```suggestion
```
that is the same link
