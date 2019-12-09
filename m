From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird: rewrite (68.2.2 -> 68.3.0)
Date: Mon, 09 Dec 2019 19:11:57 +0000
Message-ID: <75328.rc355631354@nixpkgs.nixlore.dev>
In-Reply-To: <75328.rc355563795@nixpkgs.nixlore.dev>
References: <75328@nixpkgs.nixlore.dev> <75328.rc355563795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75328#discussion_r355631354
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/default.nix b/pkgs/applications/networking/mailreaders/thunderbird/default.nix
> @@ -1,196 +1,213 @@
> [...]
> -, icu, libpng, jemalloc
> -, autoconf213, which, m4, fetchpatch
> -, writeScript, xidel, common-updater-scripts, coreutils, gnused, gnugrep, curl
> -, runtimeShell
> -, cargo, rustc, rust-cbindgen, llvmPackages, nasm
> -, enableGTK3 ? false, gtk3, gnome3, wrapGAppsHook, makeWrapper
> -, enableCalendar ? true
> +{ lib, fetchurl, makeDesktopItem, makeWrapper, runtimeShell, stdenv

Applied nixfmt and will accept what the machines say.
