From: "EvilBoi123" <EvilBoi123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jay: init modules and add myself as maintainers list
Date: Tue, 22 Dec 2026 04:50:58 +0000
Message-ID: <600167.rc5011875791@nixpkgs.nixlore.dev>
In-Reply-To: <600167.rc5005668643@nixpkgs.nixlore.dev>
References: <600167@nixpkgs.nixlore.dev> <600167.rc5005668643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600167#discussion_r5011875791
X-GitHub-Login: EvilBoi123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

i've added you
