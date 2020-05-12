From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixUnstable: pre7346_5e7ccdc9 -> pre7534_b92f58f6
Date: Tue, 12 May 2020 13:35:25 +0000
Message-ID: <87663.rc423737487@nixpkgs.nixlore.dev>
In-Reply-To: <87663.rc423730532@nixpkgs.nixlore.dev>
References: <87663@nixpkgs.nixlore.dev> <87663.rc423730532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87663#discussion_r423737487
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -188,18 +191,18 @@ in rec {
> [...]
> +      rev = "b92f58f6d9e44f97002d1722bd77bad939824c1c";
> +      sha256 = "1p791961y5v04kpz37g6hm98f1ig7i34inxl9dcj3pbqhf5kicxg";
>      };
>  
>      crates = fetchurl {
> -      url = "https://hydra.nixos.org/build/115942497/download/1/nix-vendored-crates-2.4pre20200403_3473b19.tar.xz";
> -      sha256 = "a83785553bb4bc5b28220562153e201ec555a00171466ac08b716f0c97aee45a";
> +      url = "https://hydra.nixos.org/build/118797694/download/1/nix-vendored-crates-2.4pre7534_b92f58f6.tar.xz";

Here is the build link https://hydra.nixos.org/build/118797694#tabs-summary ;)
