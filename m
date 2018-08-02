From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions: Script to generate Nix for "latest" version of all installed vscode extensions
Date: Thu, 02 Aug 2018 09:26:38 +0000
Message-ID: <44292.rc207159250@nixpkgs.nixlore.dev>
In-Reply-To: <44292.rc207145111@nixpkgs.nixlore.dev>
References: <44292@nixpkgs.nixlore.dev> <44292.rc207145111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44292#discussion_r207159250
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/update_installed_exts.sh b/pkgs/misc/vscode-extensions/update_installed_exts.sh
> @@ -0,0 +1,65 @@
> +#! /usr/bin/env nix-shell
> +#! nix-shell -i sh -p curl jq coreutils

Which is always `bash` in nixpkgs, but being explicit about `bash` is better though.
