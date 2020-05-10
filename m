From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bazarr
Date: Sun, 10 May 2020 16:58:36 +0000
Message-ID: <87495.rc422670987@nixpkgs.nixlore.dev>
In-Reply-To: <87495.patch.710e8db497b1@nixpkgs.nixlore.dev>
References: <87495@nixpkgs.nixlore.dev> <87495.patch.710e8db497b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87495#discussion_r422670987
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bazarr.nix b/nixos/modules/services/misc/bazarr.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +      openFirewall = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = "Open ports in the firewall for the bazarr web interface.";
> +      };
> +
> +      listenPort = mkOption {

Does bazarr have a "listenAddress"-like option? Does it listen on 0.0.0.0 by default or something?
