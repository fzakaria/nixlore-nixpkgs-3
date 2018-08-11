From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emby: 3.4.1.0 -> 3.5.2.0
Date: Sat, 11 Aug 2018 11:45:39 +0000
Message-ID: <44884.rc209424845@nixpkgs.nixlore.dev>
In-Reply-To: <44884.rc209393425@nixpkgs.nixlore.dev>
References: <44884@nixpkgs.nixlore.dev> <44884.rc209393425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44884#discussion_r209424845
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/emby/default.nix b/pkgs/servers/emby/default.nix
> @@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
>      mkdir -p $out/bin

I agree with you, but I think this is completely unrelated to the package update.

The package might need to be reworked anywaqy in the future to switch from Mono to .NET Core.
