From: "M-Gregoire" <M-Gregoire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] standardnotes: init at 2.3.12
Date: Tue, 30 Oct 2018 15:05:20 +0000
Message-ID: <49370.rc229345705@nixpkgs.nixlore.dev>
In-Reply-To: <49370.rc229102097@nixpkgs.nixlore.dev>
References: <49370@nixpkgs.nixlore.dev> <49370.rc229102097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49370#discussion_r229345705
X-GitHub-Login: M-Gregoire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/standardnotes/standardNotes.nix b/pkgs/applications/editors/standardnotes/standardNotes.nix
> @@ -0,0 +1,31 @@
> +{stdenv, appimage-run}:
> +
> +stdenv.mkDerivation rec {
> +  version = "2.3.11";
> +  name = "standardNotes-${version}";
> +
> +  src = fetchurl {
> +    url = "https://github.com/standardnotes/desktop/releases/download/v${version}/standard-notes-${version}-x86_64.AppImage";

Just added support to i386, thanks for the review.
