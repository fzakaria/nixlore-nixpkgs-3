From: "indiscipline" <indiscipline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Implement aria2 service for controlling a daemon via rpc.
Date: Thu, 27 Apr 2017 14:15:08 +0000
Message-ID: <25181.rc113706416@nixpkgs.nixlore.dev>
In-Reply-To: <25181.rc113684111@nixpkgs.nixlore.dev>
References: <25181@nixpkgs.nixlore.dev> <25181.rc113684111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25181#discussion_r113706416
X-GitHub-Login: indiscipline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/aria2.nix b/nixos/modules/services/networking/aria2.nix
> @@ -0,0 +1,137 @@
> [...]
> +          Whether or not to enable the headless Aria2 daemon service.
> +
> +          Aria2 daemon can be controlled via the RPC interface using
> +          one of many WebUI (http://localhost:6800/ by default).
> +
> +          Targets are downloaded to ${downloadDir} by default and are
> +          accessible to users in the "aria2" group.
> +          '';

Fixed.
