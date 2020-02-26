From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calls: 0.1.1 -> 0.1.2
Date: Wed, 26 Feb 2020 02:31:10 +0000
Message-ID: <81058.rc384244446@nixpkgs.nixlore.dev>
In-Reply-To: <81058.patch.fa7e3a20e198@nixpkgs.nixlore.dev>
References: <81058@nixpkgs.nixlore.dev> <81058.patch.fa7e3a20e198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81058#discussion_r384244446
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/calls/default.nix b/pkgs/applications/networking/calls/default.nix
> @@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
>  
>    mesonFlags = [
>      # docs fail to build
> -    # https://source.puri.sm/Librem5/calls/issues/99
> +    # "https://source.puri.sm/Librem5/calls"/issues/99

@ryantm found a bug in the URL quoting heuristic!
