From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging]: texlive: 2017 -> 2018
Date: Wed, 22 Aug 2018 06:54:51 +0000
Message-ID: <45432.rc211845819@nixpkgs.nixlore.dev>
In-Reply-To: <45432.rc211815808@nixpkgs.nixlore.dev>
References: <45432@nixpkgs.nixlore.dev> <45432.rc211815808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45432#discussion_r211845819
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -24,15 +24,15 @@ let
>        # FIXME: a proper mirror, though tarballs.nixos.org saves this case ATM

IIRC the script doesn't work on texlive, because we don't use pure fetching (we unpack, modify a bit, and fix hash of the result).
