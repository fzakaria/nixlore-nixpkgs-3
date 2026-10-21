From: "kacper-uminski" <kacper-uminski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-awk: init at 0-unstable-2026-12-28
Date: Wed, 21 Oct 2026 02:01:25 +0000
Message-ID: <575781.rc4332273421@nixpkgs.nixlore.dev>
In-Reply-To: <575781.rc4310186073@nixpkgs.nixlore.dev>
References: <575781@nixpkgs.nixlore.dev> <575781.rc4310186073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575781#discussion_r4332273421
X-GitHub-Login: kacper-uminski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261021020125.5hdSshc4xuA7yUWg0NP8OWmlpoZtrXa1qW3GtE807RU@z>

> diff --git a/pkgs/by-name/uu/uutils-awk/package.nix b/pkgs/by-name/uu/uutils-awk/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  meta = {
> +    description = "Rust implementation of awk";
> +    homepage = "https://github.com/uutils/awk";
> +    license = lib.licenses.mit;
> +    mainProgram = "awk";
> +    maintainers = with lib.maintainers; [ kacper-uminski ];
> +    platforms = lib.platforms.unix;

Done.
