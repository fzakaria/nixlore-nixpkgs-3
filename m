From: "skykanin" <skykanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add mimeType to discord package
Date: Thu, 19 Dec 2019 19:58:41 +0000
Message-ID: <76057.rc360071593@nixpkgs.nixlore.dev>
In-Reply-To: <76057.rc360045731@nixpkgs.nixlore.dev>
References: <76057@nixpkgs.nixlore.dev> <76057.rc360045731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76057#discussion_r360071593
X-GitHub-Login: skykanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/base.nix b/pkgs/applications/networking/instant-messengers/discord/base.nix
> @@ -48,6 +48,7 @@ in stdenv.mkDerivation rec {
>      inherit desktopName;
>      genericName = meta.description;
>      categories = "Network;InstantMessaging;";
> +    mimeType="x-scheme-handler/discord";

https://github.com/NixOS/nixpkgs/pull/76057/commits/8d5365677b7dbfc22f6e3c79aa381b07ffeff2c1 Fixed spacing
