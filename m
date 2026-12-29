From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devenv: 2.4.0 -> 2.5.0
Date: Tue, 29 Dec 2026 00:53:38 +0000
Message-ID: <608736.rc5080554869@nixpkgs.nixlore.dev>
In-Reply-To: <608736.patch.d89071d7897c@nixpkgs.nixlore.dev>
References: <608736@nixpkgs.nixlore.dev> <608736.patch.d89071d7897c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608736#discussion_r5080554869
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229005338.kZsb--jgePluKYgb5BsY8c4TYBSzG_YrP5mkokAAGIc@z>

> diff --git a/pkgs/by-name/de/devenv/package.nix b/pkgs/by-name/de/devenv/package.nix
> @@ -30,30 +28,19 @@
> [...]
> -  version = "2.4.0";
> -  devenvNixVersion = "2.35";
> -  devenvNixRev = "2a2ff1045ef7361212d7eac0c062534538968de6";
> +  version = "2.5.0";
>  
> -  # Patch the source directly to keep Nix's version parseable by nix-bindings.
> -  devenvNixSrc = applyPatches {
> +  # Keep the Nix fork in sync with devenv's flake.lock.

not blocking, but seems like a good candidate for `_experimental-update-script-combinators`
