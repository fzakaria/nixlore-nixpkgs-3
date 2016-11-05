From: "grp" <grp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Sat, 05 Nov 2016 06:14:39 +0000
Message-ID: <16540.rc86659120@nixpkgs.nixlore.dev>
In-Reply-To: <16540.patch.fc1f6f55ea6c@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.patch.fc1f6f55ea6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r86659120
X-GitHub-Login: grp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/developer.nix b/pkgs/development/tools/xcbuild/developer.nix
> @@ -0,0 +1,142 @@
> [...]
> +  ## ProductTypeValidationTool
> +  ## ResMerge
> +  ## Rez
> +  ## StripSymbols
> +  ## TAPI
> +  ## TiffUtil
> +  ## UnifDef
> +in

For these: I think `LSRegisterURL`, `Ld`, `Libtool`, `Lipo`, and `PBXCp` are implemented already. Some of the others might be more complicated — they aren't used even when xcbuild is run against Xcode's specifications.
