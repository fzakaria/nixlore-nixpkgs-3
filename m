From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot_4_8: init at 4.8-stable
Date: Wed, 16 Dec 2026 00:02:19 +0000
Message-ID: <601314.rc4938765159@nixpkgs.nixlore.dev>
In-Reply-To: <601314.patch.c9178e1d4512@nixpkgs.nixlore.dev>
References: <601314@nixpkgs.nixlore.dev> <601314.patch.c9178e1d4512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601314#discussion_r4938765159
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216000219.4aZ6Ge8GUH7iRZEsx_7oAyCgC-0vCLkdxD9OMRyOGG4@z>

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -80,6 +81,9 @@ rec {
>    godot_4_7 = godotPackages_4_7.godot;
>    godot_4_7-mono = godotPackages_4_7.godot-mono;
>    godot_4_7-export-templates-bin = godotPackages_4_7.export-templates-bin;
> +  godot_4_8 = godotPackages_4_8.godot;
> +  godot_4_8-mono = godotPackages_4_8.godot-mono;
> +  godot_4_8-export-templates-bin = godotPackages_4_8.export-templates-bin;
>    godot_4 = godotPackages_4.godot;

just a note: we'll want to open a second PR to point _4 -> _4_8.  that PR won't be backported, but this one may be.
