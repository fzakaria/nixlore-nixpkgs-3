From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcp-nixos: 3.0.2 -> 3.2.5
Date: Fri, 01 Jan 2027 22:56:15 +0000
Message-ID: <610343.rc5119361467@nixpkgs.nixlore.dev>
In-Reply-To: <610343.patch.3cb25a444f1f@nixpkgs.nixlore.dev>
References: <610343@nixpkgs.nixlore.dev> <610343.patch.3cb25a444f1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610343#discussion_r5119361467
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-nixos/package.nix b/pkgs/by-name/mc/mcp-nixos/package.nix
> @@ -44,6 +47,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      maintainers = with lib.maintainers; [
>        amadejkastelic
>        jamesbrink
> +      malix

confirmed
