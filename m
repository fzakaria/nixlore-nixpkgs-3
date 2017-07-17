From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add cmakeFlags for auto-type and yubikey
Date: Mon, 17 Jul 2017 23:08:55 +0000
Message-ID: <27321.rc127848949@nixpkgs.nixlore.dev>
In-Reply-To: <27321.patch.9dd2c39eb83a@nixpkgs.nixlore.dev>
References: <27321@nixpkgs.nixlore.dev> <27321.patch.9dd2c39eb83a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27321#discussion_r127848949
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepassx/community.nix b/pkgs/applications/misc/keepassx/community.nix
> @@ -20,7 +20,6 @@ stdenv.mkDerivation rec {
>      "-DWITH_GUI_TESTS=ON" 
>      "-DWITH_XC_AUTOTYPE=ON"
>      "-DWITH_XC_YUBIKEY=ON"
> -    "-DCMAKE_BUILD_TYPE=Release"

This flag is already added by default.
