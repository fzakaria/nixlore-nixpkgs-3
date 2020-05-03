From: "CloudArtAdmins" <CloudArtAdmins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protonmail-bridge: 1.2.3-1 -> 1.2.6-1
Date: Sun, 03 May 2020 16:27:39 +0000
Message-ID: <84430.rc419126685@nixpkgs.nixlore.dev>
In-Reply-To: <84430.rc418946598@nixpkgs.nixlore.dev>
References: <84430@nixpkgs.nixlore.dev> <84430.rc418946598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84430#discussion_r419126685
X-GitHub-Login: CloudArtAdmins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonmail-bridge/default.nix b/pkgs/applications/networking/protonmail-bridge/default.nix
> @@ -16,7 +16,7 @@ in mkDerivation {
>  
>    src = fetchurl {
>      url = "https://protonmail.com/download/protonmail-bridge_${version}_amd64.deb";
> -    sha256 = "032ggk9fvd19fbsqkzwzwh0hpyg8gpkrin71di7zsx6ias5innw1";
> +    sha256 = "34fdc917fb2c6f06ec6c6a71041f31ad3599b4ee5556e09ad919c36d71eac247";

The one I input used a sha256, not the nix-prefix.
If an update is released or if it causes build issues, I'll swap it back to the nix-prefix.
