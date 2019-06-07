From: "thedavidmeister" <thedavidmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ledger-live-desktop: init at 1.12.0
Date: Fri, 07 Jun 2019 05:54:45 +0000
Message-ID: <62753.rc291460158@nixpkgs.nixlore.dev>
In-Reply-To: <62753.rc291351371@nixpkgs.nixlore.dev>
References: <62753@nixpkgs.nixlore.dev> <62753.rc291351371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62753#discussion_r291460158
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/ledger-live-desktop/default.nix b/pkgs/applications/altcoins/ledger-live-desktop/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  github-user = "LedgerHQ";
> +  pname = "ledger-live-desktop";
> +  version = "1.9.1";
> +
> +  src = fetchurl {

@bhipple but we don't want the tarball of the git repo we want the app image that is built and shipped as part of the releases
