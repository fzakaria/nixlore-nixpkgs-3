From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gimp3: init at 3.0.2
Date: Tue, 01 Apr 2025 21:29:45 +0000
Message-ID: <67576.rc2023703371@nixpkgs.nixlore.dev>
In-Reply-To: <67576.patch.79e6d159bf96@nixpkgs.nixlore.dev>
References: <67576@nixpkgs.nixlore.dev> <67576.patch.79e6d159bf96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67576#discussion_r2023703371
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -31,44 +37,61 @@
> [...]
> +  alsa-lib,
>    desktopToDarwinBundle,
>    AppKit,
>    Cocoa,
> -  gtk-mac-integration-gtk2,
> -  withPython ? false,
> -  python2,
> +  unstableGitUpdater,

`hicolor-icon-theme` and `unstableGitUpdater` are not used (nit?)
