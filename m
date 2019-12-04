From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: init nidaqmx
Date: Wed, 04 Dec 2019 12:54:24 +0000
Message-ID: <74980.rc353726846@nixpkgs.nixlore.dev>
In-Reply-To: <74980.patch.cdc816872527@nixpkgs.nixlore.dev>
References: <74980@nixpkgs.nixlore.dev> <74980.patch.cdc816872527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74980#discussion_r353726846
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nidaqmx/default.nix b/pkgs/development/libraries/nidaqmx/default.nix
> @@ -0,0 +1,198 @@
> [...]
> +}:
> +
> +let
> +
> +  repo = lib.importJSON ./repo.json;
> +
> +  # Add symbolic links to versioned .so files.
> +  addSharedObjectVersioningLinksHook = writeShellScript "add-shared-object-versioning-links" ''

Not needed anymore
