From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] verus: init at 0.2026.12.06.d8ac11a
Date: Thu, 03 Dec 2026 17:37:56 +0000
Message-ID: <595697.rc4788830114@nixpkgs.nixlore.dev>
In-Reply-To: <595697.patch.c77f882cf8e5@nixpkgs.nixlore.dev>
References: <595697@nixpkgs.nixlore.dev> <595697.patch.c77f882cf8e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595697#discussion_r4788830114
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203173756.rCilET_7kubg5d7wxuiB0-1grp0SaGS-XbFrfXshm_c@z>

> diff --git a/pkgs/by-name/ve/verusfmt/package.nix b/pkgs/by-name/ve/verusfmt/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    repo = "verusfmt";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-Zaw90tm6R8hhcwLGyotNmoW86ZHQPmn/iqJvHqxXCbM=";
> +  };
> +
> +  cargoHash = "sha256-uZwL5DTdcvpNkuTDh3YJY9/SPWm5yDRi/5qBldhd6ro=";
> +
> +  buildNoDefaultFeatures = true;

Put a comment explaining why this is disabled
