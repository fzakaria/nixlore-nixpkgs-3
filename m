From: "rake5k" <rake5k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxconsoletools: rename from linuxConsoleTools, enable strictDeps & structuredAttrs
Date: Sat, 18 Jul 2026 17:53:27 +0000
Message-ID: <496300.rc3608875713@nixpkgs.nixlore.dev>
In-Reply-To: <496300.patch.68d34925cfbb@nixpkgs.nixlore.dev>
References: <496300@nixpkgs.nixlore.dev> <496300.patch.68d34925cfbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496300#discussion_r3608875713
X-GitHub-Login: rake5k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260718175327.jA5jDvWAzq2m1yjx0AhMf0fV2sk-2vwBmoJK4Q0B97c@z>

> diff --git a/pkgs/by-name/li/linuxconsoletools/package.nix b/pkgs/by-name/li/linuxconsoletools/package.nix
> @@ -11,6 +11,9 @@ stdenv.mkDerivation (finalAttrs: {
>    pname = "linuxconsoletools";
>    version = "1.8.1";
>  
> +  strictDeps = true;
> +  __structuredAttrs = true;

I would put these unrelated (to the rename) additions into a separate commit, at least.
