From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 2.66.0 -> 2.68.0
Date: Fri, 23 Sep 2016 03:00:58 +0000
Message-ID: <18862.rc80174780@nixpkgs.nixlore.dev>
In-Reply-To: <18862.patch.8212b2e0b5bf@nixpkgs.nixlore.dev>
References: <18862@nixpkgs.nixlore.dev> <18862.patch.8212b2e0b5bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18862#discussion_r80174780
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
> @@ -129,14 +129,14 @@ stdenv.mkDerivation rec {
>      ];
>      categories = "Office";
>      extraEntries = ''
> -      Actions=ebook-edit ebook-viewer
> +      Actions=Edit;Viewer;

Is there a standard somewhere for how the actions are named?
