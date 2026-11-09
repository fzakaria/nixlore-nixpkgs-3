From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencode-browse: init at 0.4.0
Date: Mon, 09 Nov 2026 18:51:40 +0000
Message-ID: <585097.rc4516638778@nixpkgs.nixlore.dev>
In-Reply-To: <585097.patch.082e84b632cc@nixpkgs.nixlore.dev>
References: <585097@nixpkgs.nixlore.dev> <585097.patch.082e84b632cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585097#discussion_r4516638778
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109185140.HgYuCqBdGHXhE2LB-qwZ3ANNYikCrtnAkxeVYE2uN6U@z>

> diff --git a/pkgs/by-name/op/opencode-browse/package.nix b/pkgs/by-name/op/opencode-browse/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    license = with lib.licenses; [
> +      mit
> +      asl20
> +      isc
> +    ];
> +    maintainers = with lib.maintainers; [ repparw ];
> +    mainProgram = "browse";
> +    platforms = lib.platforms.linux;

It's a typescript project and opencode itself supports all 4 architectures, any reason for this being Linux only?
