From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ds4: init at 0-unstable-2026-09-16
Date: Sun, 27 Sep 2026 14:09:12 +0000
Message-ID: <565378.rc4115640152@nixpkgs.nixlore.dev>
In-Reply-To: <565378.patch.41061e34db1a@nixpkgs.nixlore.dev>
References: <565378@nixpkgs.nixlore.dev> <565378.patch.41061e34db1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565378#discussion_r4115640152
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260927140912.4N1fr685gVCy8Ml3WeYMSHNAxZBncd_jUPIYg4Z2VGo@z>

> diff --git a/nixos/modules/services/misc/ds4.nix b/nixos/modules/services/misc/ds4.nix
> @@ -0,0 +1,320 @@
> [...]
> +    cors = lib.mkOption {
> +      description = "Enable CORS headers for browser-based clients.";
> +      default = false;
> +      type = lib.types.bool;
> +    };
> +
> +    gpuDeviceIds = lib.mkOption {
> +      description = "GPU device IDs for multi-GPU inference (e.g. '0,1').";

We should not repeat the example here
