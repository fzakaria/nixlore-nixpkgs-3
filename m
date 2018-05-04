From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] macOS closure-size reduction
Date: Fri, 04 May 2018 01:26:14 +0000
Message-ID: <39940.rc185975898@nixpkgs.nixlore.dev>
In-Reply-To: <39940.rc185957914@nixpkgs.nixlore.dev>
References: <39940@nixpkgs.nixlore.dev> <39940.rc185957914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39940#discussion_r185975898
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix
> @@ -3,10 +3,13 @@
>    removefile, libresolv, Libnotify, libplatform, libpthread, mDNSResponder, launchd, libutil, version }:
>  
>  appleDerivation rec {
> -  phases = [ "unpackPhase" "installPhase" ];

Yeah, this was all clueless @copumpkin right at the beginning of his Nix career not knowing what he's doing. And yes, he occasionally speaks of himself in the third person.
