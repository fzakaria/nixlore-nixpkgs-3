From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable KDE integration in LibreOffice
Date: Sun, 24 Nov 2019 20:55:10 +0000
Message-ID: <73387.c557926978@nixpkgs.nixlore.dev>
In-Reply-To: <73387@nixpkgs.nixlore.dev>
References: <73387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73387#issuecomment-557926978
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done some experimenting. So far I cannot get qmake to run properly:
```
Skipping configure process.QMAKEPATH=/nix/store/kv6mipfp13cl4m39c33a7kn0b3yzjs1v-qtbase-5.12.5-dev
qmake PREFIX=/nix/store/pfli681v3iskil5whl0r17q8zifrza46-libreoffice-6.3.3.2 NIX_OUTPUT_OUT=/nix/store/pfli681v3iskil5whl0r17q8zifrza46-libreoffice-6.3.3.2 NIX_OUTPUT_DEV=/nix/store/kxsnvnhqg644by2kyydjvhmqgzv49fyf-libreoffice-6.3.3.2-dev NIX_OUTPUT_BIN=/nix/store/pfli681v3iskil5whl0r17q8zifrza46-libreoffice-6.3.3.2 NIX_OUTPUT_DOC=/nix/store/kxsnvnhqg644by2kyydjvhmqgzv49fyf-libreoffice-6.3.3.2-dev/share/doc/qt-5.12.5 NIX_OUTPUT_QML=/nix/store/pfli681v3iskil5whl0r17q8zifrza46-libreoffice-6.3.3.2/lib/qt-5.12.5/qml NIX_OUTPUT_PLUGIN=/nix/store/pfli681v3iskil5whl0r17q8zifrza46-libreoffice-6.3.3.2/lib/qt-5.12.5/plugins
Usage: qmake [mode] [options] [files]
```

It would be interesting to compare the build output with that of a passing build. Is there a log of a build for some other distro available somewhere?
