From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (JavaFXSceneBuilder): Init at version 2
Date: Sun, 05 Jan 2020 00:09:42 +0000
Message-ID: <51564.rc363061694@nixpkgs.nixlore.dev>
In-Reply-To: <51564.patch.108263b1959b@nixpkgs.nixlore.dev>
References: <51564@nixpkgs.nixlore.dev> <51564.patch.108263b1959b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51564#discussion_r363061694
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/javafx-scene-builder/default.nix b/pkgs/applications/editors/javafx-scene-builder/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  version = "2_0";
> +  name = "${pname}-${version}";
> +
> +  src = requireFile {
> +    name = "javafx_scenebuilder-${version}-linux-x64.tar.gz";
> +      sha256 = "0b66wxrg9n6i0ysvl4n07kj1d5zqk32vywxrvdn3spykn8pxixj4";
> +    message = ''
> +      SceneBuilder cannot be downloaded without license acception.

```suggestion
      SceneBuilder cannot be downloaded without accepting a license.
```
