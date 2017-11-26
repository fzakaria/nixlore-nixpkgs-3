From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Aarch64 Netboot
Date: Sun, 26 Nov 2017 00:40:24 +0000
Message-ID: <32031.rc153057189@nixpkgs.nixlore.dev>
In-Reply-To: <32031.patch.08b8bc24cb81@nixpkgs.nixlore.dev>
References: <32031@nixpkgs.nixlore.dev> <32031.patch.08b8bc24cb81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32031#discussion_r153057189
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -1,6 +1,6 @@
>  { nixpkgs ? { outPath = ./..; revCount = 56789; shortRev = "gfedcba"; }
>  , stableBranch ? false
> -, supportedSystems ? [ "x86_64-linux" ]
> +, supportedSystems ? [ "x86_64-linux" "aarch64-linux" ]

I'm not certain we want to do this yet. Thoughts?
