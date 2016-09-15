From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mplayer: fix on darwin
Date: Thu, 15 Sep 2016 06:06:12 +0000
Message-ID: <18577.c247243279@nixpkgs.nixlore.dev>
In-Reply-To: <18577@nixpkgs.nixlore.dev>
References: <18577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18577#issuecomment-247243279
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
-- Performing Test __KDE_HAVE_GCC_VISIBILITY - Success
-- Found KDE 4.12 include dir: /nix/store/cxljj7qabcsxfaa9gyvif3azcj76p6sc-kdelibs-4.14.23/include
-- Found KDE 4.12 library dir: /nix/store/cxljj7qabcsxfaa9gyvif3azcj76p6sc-kdelibs-4.14.23/lib
-- Found the KDE4 kconfig_compiler preprocessor: /nix/store/cxljj7qabcsxfaa9gyvif3azcj76p6sc-kdelibs-4.14.23/bin/kconfig_compiler
-- Found automoc4: /nix/store/czjg0sjarxm9z4xf0ig32aakbiz6h479-automoc4-0.9.88/bin/automoc4
-- WARNING: you are using the obsolete 'PKGCONFIG' macro, use FindPkgConfig
-- WARNING: you are using the obsolete 'PKGCONFIG' macro, use FindPkgConfig
-- WARNING: you are using the obsolete 'PKGCONFIG' macro, use FindPkgConfig
-- WARNING: you are using the obsolete 'PKGCONFIG' macro, use FindPkgConfig
-- PKGCONFIG() indicates that gtk+-x11-2.0 is not installed (install the package which contains gtk+-x11-2.0.pc if you want to support this feature)
-- WARNING: you are using the obsolete 'PKGCONFIG' macro, use FindPkgConfig
CMake Error at CMakeLists.txt:61 (check_include_files):
  Unknown CMake command "check_include_files".


-- Configuring incomplete, errors occurred!
```
