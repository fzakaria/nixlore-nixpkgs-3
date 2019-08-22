From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_libxmlb:_0.1.10_=E2=86=92_0.1.11?=
Date: Thu, 22 Aug 2019 23:44:04 +0000
Message-ID: <67308.rc316927877@nixpkgs.nixlore.dev>
In-Reply-To: <67308.rc316926866@nixpkgs.nixlore.dev>
References: <67308@nixpkgs.nixlore.dev> <67308.rc316926866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67308#discussion_r316927877
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxmlb/default.nix b/pkgs/development/libraries/libxmlb/default.nix
> @@ -28,6 +68,12 @@ stdenv.mkDerivation rec {
>  
>    doCheck = true;
>  
> +  passthru = {
> +    tests = {
> +      installed-tests = nixosTests.libxmlb;

Checked, guess it's not :+1:
