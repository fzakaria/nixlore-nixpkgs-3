From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (JavaFXSceneBuilder): Init at version 2
Date: Wed, 19 Dec 2018 17:05:23 +0000
Message-ID: <51564.rc242999001@nixpkgs.nixlore.dev>
In-Reply-To: <51564.patch.108263b1959b@nixpkgs.nixlore.dev>
References: <51564@nixpkgs.nixlore.dev> <51564.patch.108263b1959b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51564#discussion_r242999001
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/javafx-scene-builder/default.nix b/pkgs/applications/editors/javafx-scene-builder/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  src = requireFile {
> +    name = "javafx_scenebuilder-${version}-linux-x64.tar.gz";
> +      sha256 = "0b66wxrg9n6i0ysvl4n07kj1d5zqk32vywxrvdn3spykn8pxixj4";
> +    message = ''
> +      SceneBuilder cannot be downloaded without license acception.
> +      1. Download a copy from https://www.oracle.com/technetwork/java/javase/downloads/javafxscenebuilder-1x-archive-2199384.html
> +      2. In a shell, execute:
> +         nix-prefetch-url file:///path/to/Xcode_7.2.dmg

Make sure to update this text for javascenebuilder
