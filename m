From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] p2poolv2: init at 0.21.0
Date: Fri, 20 Nov 2026 16:22:08 +0000
Message-ID: <586845.rc4644879145@nixpkgs.nixlore.dev>
In-Reply-To: <586845.patch.5ba6a0a41736@nixpkgs.nixlore.dev>
References: <586845@nixpkgs.nixlore.dev> <586845.patch.5ba6a0a41736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586845#discussion_r4644879145
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120162208.iAJPl88_tyjwN_VXs_KO8UExj42eyt6fnvZF1kRfHhI@z>

> diff --git a/pkgs/by-name/p2/p2poolv2/package.nix b/pkgs/by-name/p2/p2poolv2/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    aws-lc
> +    zstd
> +  ];
> +
> +  meta = {
> +    description = "Peer-to-peer Bitcoin mining pool where miners coordinate directly and verify their rewards without centralized operators";
> +    license = with lib.licenses; [
> +      asl20 # apache 2.0

Comment not needed here.
