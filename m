From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{hassette,hassette-client,hassette-wire}: init at 0.70.0
Date: Mon, 30 Nov 2026 11:49:29 +0000
Message-ID: <582923.rc4738730140@nixpkgs.nixlore.dev>
In-Reply-To: <582923.rc4720110978@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev> <582923.rc4720110978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923#discussion_r4738730140
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130114929.VvyBwrTiEOTTqii0jlETwFpwg_8x1eLJYOlXBZ3ghu0@z>

> diff --git a/pkgs/servers/home-assistant/custom-components/hassette/package.nix b/pkgs/servers/home-assistant/custom-components/hassette/package.nix
> @@ -0,0 +1,40 @@
> +{
> +  lib,
> +  buildHomeAssistantComponent,
> +  fetchFromGitHub,
> +  hassette-client,
> +}:
> +
> +buildHomeAssistantComponent rec {

Converted to `finalAttrs`.
