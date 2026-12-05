From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 262.2 -> 263
Date: Sat, 05 Dec 2026 21:54:02 +0000
Message-ID: <594575.rc4813539225@nixpkgs.nixlore.dev>
In-Reply-To: <594575.patch.32f38766e233@nixpkgs.nixlore.dev>
References: <594575@nixpkgs.nixlore.dev> <594575.patch.32f38766e233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594575#discussion_r4813539225
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205215402.d4xeYu6Vrnbbb19snsy4IKLD8ntrXZ2fhE7ls4XTpos@z>

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -214,13 +235,13 @@ let
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    inherit pname;
> -  version = "262.2";
> +  version = "263-rc1";

[`263-rc2`](https://github.com/systemd/systemd/releases/tag/v263-rc2) is out
