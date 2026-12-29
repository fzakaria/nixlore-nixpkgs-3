From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: 26.04 -> 26.12
Date: Tue, 29 Dec 2026 14:40:37 +0000
Message-ID: <608936.rc5087093093@nixpkgs.nixlore.dev>
In-Reply-To: <608936.rc5086992096@nixpkgs.nixlore.dev>
References: <608936@nixpkgs.nixlore.dev> <608936.rc5086992096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608936#discussion_r5087093093
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
> @@ -47,16 +48,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        --replace-fail 'niri' "$out/bin/niri"

Right, I forgot about this.

This also reminds me, should we patch the desktop file (`Exec=niri`) too?

https://github.com/user-attachments/assets/aafe5c49-7edc-45db-af0c-db6a6fe6d2ac
