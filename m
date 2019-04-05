From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] evince: enable all backends
Date: Fri, 05 Apr 2019 12:37:22 +0000
Message-ID: <58277.rc272568034@nixpkgs.nixlore.dev>
In-Reply-To: <58277.patch.e0a90a5fc182@nixpkgs.nixlore.dev>
References: <58277@nixpkgs.nixlore.dev> <58277.patch.e0a90a5fc182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58277#discussion_r272568034
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/evince/default.nix b/pkgs/desktops/gnome-3/core/evince/default.nix
> @@ -20,34 +21,52 @@
>  , libarchive
>  , libsecret
>  , wrapGAppsHook
> +, gtk-doc

Why add gtk-doc and then not use it?
