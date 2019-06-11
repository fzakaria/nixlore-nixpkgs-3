From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: 0.4.20 -> 0.4.21 (module, drop deps.nix)
Date: Tue, 11 Jun 2019 11:52:42 +0000
Message-ID: <62917.rc292414953@nixpkgs.nixlore.dev>
In-Reply-To: <62917.rc291868729@nixpkgs.nixlore.dev>
References: <62917@nixpkgs.nixlore.dev> <62917.rc291868729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62917#discussion_r292414953
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ipfs/default.nix b/pkgs/applications/networking/ipfs/default.nix
> @@ -1,21 +1,21 @@
> -{ stdenv, buildGoPackage, fetchFromGitHub }:
> +{ stdenv, buildGoModule, fetchFromGitHub }:
>  
> -buildGoPackage rec {
> +buildGoModule rec {
>    name = "ipfs-${version}";

Yes it does, I just missed it :innocent: .  Updated accordingly, thanks!
