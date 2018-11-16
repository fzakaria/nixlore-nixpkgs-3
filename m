From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfsTools: incorporate 4k-alignment option patch
Date: Fri, 16 Nov 2018 08:58:05 +0000
Message-ID: <49200.rc234130029@nixpkgs.nixlore.dev>
In-Reply-To: <49200.patch.f6ec50877cee@nixpkgs.nixlore.dev>
References: <49200@nixpkgs.nixlore.dev> <49200.patch.f6ec50877cee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49200#discussion_r234130029
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/squashfs/default.nix b/pkgs/tools/filesystems/squashfs/default.nix
> @@ -22,6 +22,7 @@ stdenv.mkDerivation rec {
>      ./0001-If-SOURCE_DATE_EPOCH-is-set-override-timestamps-with.patch
>      ./0002-If-SOURCE_DATE_EPOCH-is-set-also-clamp-content-times.patch
>      ./0003-remove-frag-deflator-thread.patch

Can you move the comment from above directly to this patches and make a newline after them so it is clear that the 4k align patch is not meant for reproducibility?
