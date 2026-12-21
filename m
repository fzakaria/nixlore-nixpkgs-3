From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jay: init modules and add myself as maintainers list
Date: Mon, 21 Dec 2026 18:02:01 +0000
Message-ID: <600167.rc5005668643@nixpkgs.nixlore.dev>
In-Reply-To: <600167.patch.972159966a11@nixpkgs.nixlore.dev>
References: <600167@nixpkgs.nixlore.dev> <600167.patch.972159966a11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600167#discussion_r5005668643
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221180201.T1JyPq65NakNxnAqjYwK2ZPIDyLsSIqFkaXwuDScTxo@z>

> diff --git a/nixos/modules/programs/wayland/jay.nix b/nixos/modules/programs/wayland/jay.nix
> @@ -0,0 +1,47 @@
> [...]
> +        enableWlrPortal = false;
> +        enableXWayland = true;
> +      })
> +    ]
> +  );
> +
> +  meta.maintainers = with lib.maintainers; [
> +    evilboi123

Please add me as a maintainer of the module too, I'd be happy to help contribute to it :-)
