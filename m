From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Force check the filesystem before resizing
Date: Wed, 28 Jun 2017 15:50:16 +0000
Message-ID: <26912.rc124580019@nixpkgs.nixlore.dev>
In-Reply-To: <26912.rc124560830@nixpkgs.nixlore.dev>
References: <26912@nixpkgs.nixlore.dev> <26912.rc124560830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26912#discussion_r124580019
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
> @@ -301,6 +301,7 @@ mountFS() {
>          *x-nixos.autoresize*)
>              if [ "$fsType" = ext2 -o "$fsType" = ext3 -o "$fsType" = ext4 ]; then

This line is not part of this PR, so suggesting improvements to it is kind of off-topic for this PR.
