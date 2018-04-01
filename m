From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Updates gstreamer and plugins to 1.14.0
Date: Sun, 01 Apr 2018 02:53:56 +0000
Message-ID: <38149.rc178446808@nixpkgs.nixlore.dev>
In-Reply-To: <38149.r108507198@nixpkgs.nixlore.dev>
References: <38149@nixpkgs.nixlore.dev> <38149.r108507198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38149#discussion_r178446808
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/core/fix_install_dir.patch b/pkgs/development/libraries/gstreamer/core/fix_install_dir.patch
> @@ -0,0 +1,48 @@
> +diff --git a/gst/meson.build b/gst/meson.build

These files are quite good, but can be made even better, see [0001-meson-respect-includedir-option-for-installing-heade.patch](https://github.com/NixOS/nixpkgs/files/1866075/0001-meson-respect-includedir-option-for-installing-heade.txt). Ideally, we would submit the patches to gstreamer bugzilla and use `fetchurl` to obtain them instead of including them to the repo.
