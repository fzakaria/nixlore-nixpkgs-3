From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/luksroot: copy gpg key paths to store first
Date: Sat, 28 Sep 2019 10:43:58 +0000
Message-ID: <67582.rc329306054@nixpkgs.nixlore.dev>
In-Reply-To: <67582.patch.c64e0c2e0b73@nixpkgs.nixlore.dev>
References: <67582@nixpkgs.nixlore.dev> <67582.patch.c64e0c2e0b73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67582#discussion_r329306054
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -598,8 +598,8 @@ in
>  
>                  publicKey = mkOption {

the option should be renamed to publicKeys
