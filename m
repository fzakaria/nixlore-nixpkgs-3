From: "firmero" <firmero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.window-is-ready-remover: init at unstable-2020-03-25
Date: Thu, 30 Apr 2020 23:49:10 +0000
Message-ID: <86361.rc418351058@nixpkgs.nixlore.dev>
In-Reply-To: <86361.rc417667308@nixpkgs.nixlore.dev>
References: <86361@nixpkgs.nixlore.dev> <86361.rc417667308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86361#discussion_r418351058
X-GitHub-Login: firmero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24094,6 +24094,7 @@ in
>      topicons-plus = callPackage ../desktops/gnome-3/extensions/topicons-plus { };
>      window-corner-preview = callPackage ../desktops/gnome-3/extensions/window-corner-preview { };
>      workspace-matrix = callPackage ../desktops/gnome-3/extensions/workspace-matrix { };
> +    window-is-ready-remover = callPackage ../desktops/gnome-3/extensions/window-is-ready-remover { };

Fixed.
