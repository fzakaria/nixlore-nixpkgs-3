From: "cmfwyp" <cmfwyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 2.66.0 -> 2.68.0
Date: Fri, 23 Sep 2016 03:30:19 +0000
Message-ID: <18862.rc80176791@nixpkgs.nixlore.dev>
In-Reply-To: <18862.rc80174781@nixpkgs.nixlore.dev>
References: <18862@nixpkgs.nixlore.dev> <18862.rc80174781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18862#discussion_r80176791
X-GitHub-Login: cmfwyp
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

Kind of: https://specifications.freedesktop.org/desktop-entry-spec/desktop-entry-spec-latest.html#example.
