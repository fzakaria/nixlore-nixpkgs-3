From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_syncthingtray:_2.1.7_=E2=86=92_2.1.10?=
Date: Sun, 13 Dec 2026 16:00:33 +0000
Message-ID: <601889.rc4904933006@nixpkgs.nixlore.dev>
In-Reply-To: <601889.rc4904911328@nixpkgs.nixlore.dev>
References: <601889@nixpkgs.nixlore.dev> <601889.rc4904911328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601889#discussion_r4904933006
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213160033.TStutXDkdO8rzMkppJL8zQY4MpNkNs6kQXIFFVozFk8@z>

> diff --git a/pkgs/by-name/sy/syncthingtray/package.nix b/pkgs/by-name/sy/syncthingtray/package.nix
> @@ -68,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
>      kdePackages.wrapQtAppsHook
>      cmake
>      kdePackages.qttools
> +    perl

```
       > CMake Error at /nix/store/dajn5xqc1wpjvlv53r2x7gydzbyk6ind-qtutilities-6.24.0/share/qtutilities/cmake/modules/QtGuiConfig.cmake:110 (message):
       >   Unable to find Perl, set PERL_BIN to the path of Perl's executable.
       > Call Stack (most recent call first):
       >   syncthingwidgets/CMakeLists.txt:375 (qt_utilities_change_qt_quick_controls_style)
       >
       >
```
