From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Kdepim 16.08
Date: Fri, 18 Nov 2016 17:57:28 +0000
Message-ID: <20531.rc88705824@nixpkgs.nixlore.dev>
In-Reply-To: <20531.patch.5f07f062eeb4@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev> <20531.patch.5f07f062eeb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531#discussion_r88705824
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/kde-5/applications/akonadi-contacts.nix b/pkgs/desktops/kde-5/applications/akonadi-contacts.nix
> @@ -0,0 +1,41 @@
> [...]
> +, kcontacts
> +, kdelibs4support
> +, kdoctools
> +, kio
> +, kmime
> +, lib
> +, libical
> +, qt5

Use `qtwebengine` directly to ensure that everything gets built with the same version of Qt 5.
