From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubiaoth-desktop: 4.3.6 -> 5.0.2
Date: Thu, 27 Feb 2020 06:26:19 +0000
Message-ID: <81162.rc384933897@nixpkgs.nixlore.dev>
In-Reply-To: <81162.patch.3d0626f9508a@nixpkgs.nixlore.dev>
References: <81162@nixpkgs.nixlore.dev> <81162.patch.3d0626f9508a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81162#discussion_r384933897
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/yubioath-desktop/default.nix b/pkgs/applications/misc/yubioath-desktop/default.nix
> @@ -48,11 +48,18 @@ mkDerivation rec {
> [...]
> +      event-based HOTP one-time password codes, with the help of a YubiKey that
> +      protects the shared secrets.
> +    '';
>  
> -    homepage = https://www.yubico.com/support/knowledge-base/categories/articles/yubico-authenticator-download/;
> +    homepage = https://developers.yubico.com/yubioath-desktop;
> +    downloadPage = https://developers.yubico.com/yubioath-desktop/Releases/;
> +    changelog = https://developers.yubico.com/yubioath-desktop/Release_Notes.html;

URLs should be quoted. See RFC 45 for more information: https://github.com/NixOS/rfcs/pull/45.
