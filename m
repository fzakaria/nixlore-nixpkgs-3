From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-desktop: init at 19.39161.1
Date: Tue, 01 Dec 2026 23:07:51 +0000
Message-ID: <587988.rc4762322748@nixpkgs.nixlore.dev>
In-Reply-To: <587988.patch.a62e67e29c63@nixpkgs.nixlore.dev>
References: <587988@nixpkgs.nixlore.dev> <587988.patch.a62e67e29c63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587988#discussion_r4762322748
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201230751.DpY2Vpto4PO6GLSgnEC2BCnSHTE4jhzGcBd7nduvqoU@z>

> diff --git a/pkgs/by-name/cl/claude-desktop/package.nix b/pkgs/by-name/cl/claude-desktop/package.nix
> @@ -0,0 +1,281 @@
> [...]
> +  systemd,
> +  uv,
> +  virtiofsd,
> +  vulkan-loader,
> +  xdg-utils,
> +  # Needed to import Chrome data on KDE, pulls in Qt
> +  withKwallet ? false,
> +  # Deprecated, local Cowork tasks started before October 2026 run in a QEMU/KVM VM

Why do we add deprecated options?
