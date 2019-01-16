From: "HaoZeke" <HaoZeke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conan: 1.6.0 -> 1.11.2
Date: Wed, 16 Jan 2019 11:49:13 +0000
Message-ID: <53380.rc248251365@nixpkgs.nixlore.dev>
In-Reply-To: <53380.rc248211192@nixpkgs.nixlore.dev>
References: <53380@nixpkgs.nixlore.dev> <53380.rc248211192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53380#discussion_r248251365
X-GitHub-Login: HaoZeke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/conan/default.nix b/pkgs/development/tools/build-managers/conan/default.nix
> @@ -1,80 +1,73 @@
> [...]
>  let newPython = python3.override {
>    packageOverrides = self: super: {
>      distro = super.distro.overridePythonAttrs (oldAttrs: rec {
> -      version = "1.1.0";
> +      version = "1.2.0";
>        src = oldAttrs.src.override {
>          inherit version;
>          sha256 = "1vn1db2akw98ybnpns92qi11v94hydwp130s8753k6ikby95883j";

Sorry but that version of the file was not the one merged.

https://github.com/NixOS/nixpkgs/blob/fd5b4eeb19154efd00195fac9f79583a4562ba1e/pkgs/development/tools/build-managers/conan/default.nix
