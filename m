From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lappverk: init at 0.1.0
Date: Mon, 29 Dec 2025 12:50:19 +0000
Message-ID: <474975.rc2650905305@nixpkgs.nixlore.dev>
In-Reply-To: <474975.patch.a163facfddef@nixpkgs.nixlore.dev>
References: <474975@nixpkgs.nixlore.dev> <474975.patch.a163facfddef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474975#discussion_r2650905305
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251229125019.dJXRtbtSHQBwB7dfi3Yc3Qbdy8uGNKjT_FdPpELuyZs@z>

> diff --git a/pkgs/by-name/la/lappverk/package.nix b/pkgs/by-name/la/lappverk/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  buildInputs = [
> +    libgit2
> +    openssl
> +    zlib
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    darwin.apple_sdk.frameworks.Security

shoud be can deleted
