From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] acme-dns: init at 0.8
Date: Mon, 20 Apr 2020 16:06:26 +0000
Message-ID: <83474.rc411502456@nixpkgs.nixlore.dev>
In-Reply-To: <83474.patch.97fe33e99607@nixpkgs.nixlore.dev>
References: <83474@nixpkgs.nixlore.dev> <83474.patch.97fe33e99607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83474#discussion_r411502456
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/acme-dns.nix b/nixos/modules/services/security/acme-dns.nix
> @@ -0,0 +1,412 @@
> [...]
> +
> +        # NoNewPrivileges is implied by DynamicUser.
> +
> +        # ProtectSystem=strict is implied by DynamicUser.
> +
> +        # ProtectHome is redundant with TemporaryFileSystem.
> +
> +        # PrivateTmp is implied by DynamicUser.

We can probably drop these comments.
