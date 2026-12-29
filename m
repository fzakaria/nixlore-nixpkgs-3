From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swaywardlock: init at 26.10.0-beta.4
Date: Tue, 29 Dec 2026 14:35:12 +0000
Message-ID: <608923.rc5087036140@nixpkgs.nixlore.dev>
In-Reply-To: <608923.patch.673b5ffb2b5a@nixpkgs.nixlore.dev>
References: <608923@nixpkgs.nixlore.dev> <608923.patch.673b5ffb2b5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608923#discussion_r5087036140
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swaywardlock/package.nix b/pkgs/by-name/sw/swaywardlock/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +  pango,
> +  pkg-config,
> +  python3,
> +  rustPlatform,
> +  scdoc,
> +  versionCheckHook,
> +  wayland,
> +}:

Please some structure. Same as in #608924
