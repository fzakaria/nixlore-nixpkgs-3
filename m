From: "jakob1379" <jakob1379@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/t3code: init
Date: Mon, 21 Dec 2026 11:55:00 +0000
Message-ID: <566470.rc5000757966@nixpkgs.nixlore.dev>
In-Reply-To: <566470.rc4762438006@nixpkgs.nixlore.dev>
References: <566470@nixpkgs.nixlore.dev> <566470.rc4762438006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566470#discussion_r5000757966
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221115500.-Rh2iheKRgx2aXmboTF3YX47EaVTLVuBliYWPsGdPaU@z>

> diff --git a/nixos/modules/services/web-apps/t3code.nix b/nixos/modules/services/web-apps/t3code.nix
> @@ -0,0 +1,99 @@
> [...]
> +        description = "T3 Code user";
> +      })
> +    ];
> +
> +    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
> +  };
> +
> +  meta.maintainers = with lib.maintainers; [

inherited, but with me added on top for this service module only.
