From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librime: 1.5.0 -> 1.5.3
Date: Wed, 03 Jul 2019 13:08:07 +0000
Message-ID: <63220.rc299946034@nixpkgs.nixlore.dev>
In-Reply-To: <63220.patch.8f45108517ca@nixpkgs.nixlore.dev>
References: <63220@nixpkgs.nixlore.dev> <63220.patch.8f45108517ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63220#discussion_r299946034
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librime/default.nix b/pkgs/development/libraries/librime/default.nix
> @@ -3,13 +3,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "librime";
> -  version = "1.5.0";
> +  version = "1.5.2";

1.5.3 was released recently, would you mind updating it? https://github.com/rime/librime/releases/tag/1.5.3
