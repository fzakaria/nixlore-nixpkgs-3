From: "oyren" <oyren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portfolio: init at 0.46.3
Date: Sat, 16 May 2020 16:35:51 +0000
Message-ID: <77438.rc426169052@nixpkgs.nixlore.dev>
In-Reply-To: <77438.patch.beaed5b544e8@nixpkgs.nixlore.dev>
References: <77438@nixpkgs.nixlore.dev> <77438.patch.beaed5b544e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77438#discussion_r426169052
X-GitHub-Login: oyren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/portfolio/default.nix b/pkgs/applications/office/portfolio/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +, autoPatchelfHook
> +, fetchurl
> +, libsecret
> +, jre
> +, makeWrapper
> +, makeDesktopItem
> +, webkitgtk
> +, gtk3

```suggestion
, webkitgtk
, wrapGAppsHook
, gtk3
```
