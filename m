From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jump-rs: init at 0.1.7
Date: Sat, 02 Jan 2027 14:21:34 +0000
Message-ID: <610532.rc5122773957@nixpkgs.nixlore.dev>
In-Reply-To: <610532.patch.5618d48b74ff@nixpkgs.nixlore.dev>
References: <610532@nixpkgs.nixlore.dev> <610532.patch.5618d48b74ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610532#discussion_r5122773957
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/jump-rs/package.nix b/pkgs/by-name/ju/jump-rs/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    changelog = "https://github.com/WowYouCanReallyDance/jump-rs/releases/tag/v${finalAttrs.version}";
> +    license = with lib.licenses; [
> +      mit
> +      asl20
> +    ];
> +    mainProgram = "jump-rs";
> +    maintainers = with lib.maintainers; [ WowYouCanReallyDance ];
> +    platforms = lib.platforms.unix;

It won't work on linux?
