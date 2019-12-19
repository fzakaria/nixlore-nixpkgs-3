From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add mimeType to discord package
Date: Thu, 19 Dec 2019 19:30:18 +0000
Message-ID: <76057.rc360045731@nixpkgs.nixlore.dev>
In-Reply-To: <76057.patch.8d5365677b7d@nixpkgs.nixlore.dev>
References: <76057@nixpkgs.nixlore.dev> <76057.patch.8d5365677b7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76057#discussion_r360045731
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/base.nix b/pkgs/applications/networking/instant-messengers/discord/base.nix
> @@ -48,6 +48,7 @@ in stdenv.mkDerivation rec {
>      inherit desktopName;
>      genericName = meta.description;
>      categories = "Network;InstantMessaging;";
> +    mimeType="x-scheme-handler/discord";

```suggestion
    mimeType = "x-scheme-handler/discord";
```
