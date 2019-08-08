From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtpass: use qt5's mkDerivation
Date: Thu, 08 Aug 2019 12:00:48 +0000
Message-ID: <66318.r272521510@nixpkgs.nixlore.dev>
In-Reply-To: <66318@nixpkgs.nixlore.dev>
References: <66318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66318#pullrequestreview-272521510
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Build and executed the program.

Verified it is wrapped
Wrapper
```bash
#! /nix/store/xfghy8ixrhz3kyy6p724iv3cxji088dx-bash-4.4-p23/bin/bash -e
export PATH=$PATH${PATH:+':'}'/nix/store/d5k7gac5n22y4p0isgbiwxrmcw2y76jg-git-2.22.0/bin'
export PATH=$PATH${PATH:+':'}'/nix/store/j026d9911bzawfwr8w71bj471h452f47-gnupg-2.2.17/bin'
export PATH=$PATH${PATH:+':'}'/nix/store/pj1q96zayygqlmbc3mny9d4zjk89jxvn-password-store-1.7.3$
export QT_PLUGIN_PATH='/nix/store/qa3faa7dy41wxd1y2ldmg5fzc3pdwb10-qtbase-5.12.0-bin/lib/qt-5.$
export QT_PLUGIN_PATH='/nix/store/js4fqglx52l2gb8f1ad34r8b11xj3y5w-qtsvg-5.12.0-bin/lib/qt-5.1$
export QT_PLUGIN_PATH='/nix/store/xvifggs4vc2czi95gir0gpvm45ysin3s-qtdeclarative-5.12.0-bin/li$
export QML2_IMPORT_PATH='/nix/store/xvifggs4vc2czi95gir0gpvm45ysin3s-qtdeclarative-5.12.0-bin/$
export QML2_IMPORT_PATH='/nix/store/319j582m94yaar88d6qk03rgm658l26f-qtquickcontrols-5.12.0/li$
export QT_PLUGIN_PATH='/nix/store/wn784aaax0q85l5inf71ayngs14sli61-qtwayland-5.12.0-bin/lib/qt$
export QML2_IMPORT_PATH='/nix/store/wn784aaax0q85l5inf71ayngs14sli61-qtwayland-5.12.0-bin/lib/$
export XDG_DATA_DIRS='/nix/store/dllixqiww013vlc285bbrnfj4p4j18fm-qtpass-1.2.3/share'${XDG_DAT$
exec -a "$0" "/nix/store/dllixqiww013vlc285bbrnfj4p4j18fm-qtpass-1.2.3/bin/.qtpass-wrapped"  "$
```

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
