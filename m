From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lappverk: init at 0.1.0
Date: Mon, 29 Dec 2025 09:48:14 +0000
Message-ID: <474975.rc2650589402@nixpkgs.nixlore.dev>
In-Reply-To: <474975.patch.a163facfddef@nixpkgs.nixlore.dev>
References: <474975@nixpkgs.nixlore.dev> <474975.patch.a163facfddef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474975#discussion_r2650589402
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251229094814.SOcU-m1CGm3whjMKfea3qp7_OOsYBlRoIP56YzB4LlQ@z>

> diff --git a/pkgs/by-name/la/lappverk/package.nix b/pkgs/by-name/la/lappverk/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    darwin.apple_sdk.frameworks.Security
> +  ];
> +
> +  meta = {
> +    description = "Lappverk is a tool for modifying other people's software";
> +    homepage = "https://codeberg.org/natkr/lappverk";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ ];

need add
