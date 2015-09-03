From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QtCreator missing QML modules (empty welcome screen)
Date: Thu, 03 Sep 2015 07:13:35 +0000
Message-ID: <9629.c137357343@nixpkgs.nixlore.dev>
In-Reply-To: <9629@nixpkgs.nixlore.dev>
References: <9629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9629#issuecomment-137357343
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ cat /nix/store/y93kl2kpsvqyhdzgkvcws1ahg5qjdvxn-qtcreator-3.4.2/bin/qtcreator
#! /nix/store/548wfw1i43glkx8lkyjmbg59h6127qky-bash-4.3-p39/bin/bash -e
export QT_PLUGIN_PATH=/nix/store/48ykp6igjwqjglpa8gh6h1sfbg4vz2pi-qtbase-5.4.2/lib/qt5/plugins:/nix/store/nnhd0j59vzy49krprmm55vprga9mydvb-qttools-5.4.2/lib/qt5/plugins:/nix/store/ajpcshs8p70q8ykq8b7rp048hzy6b0q6-qtdeclarative-5.4.2/lib/qt5/plugins:/nix/store/r802j86yp9xmqxg01s20yr1392in4www-qtsvg-5.4.2/lib/qt5/plugins:/nix/store/85mzmrzwhp1ca855fxqhhn96dicb7yhy-qtwebkit-5.4.2/lib/qt5/plugins:/nix/store/smm3pswshlf9a205nkijvss0lx6a4z6w-qtlocation-5.4.2/lib/qt5/plugins:/nix/store/y88732is70r0kjkf9bv77bbln6askx6b-qtmultimedia-5.4.2/lib/qt5/plugins:/nix/store/3kra8shar71r9l3mqqkral9qi46b0ii1-qtsensors-5.4.2/lib/qt5/plugins${QT_PLUGIN_PATH:+:}$QT_PLUGIN_PATH
export QML2_IMPORT_PATH=/nix/store/ajpcshs8p70q8ykq8b7rp048hzy6b0q6-qtdeclarative-5.4.2/lib/qt5/qml:/nix/store/85mzmrzwhp1ca855fxqhhn96dicb7yhy-qtwebkit-5.4.2/lib/qt5/qml:/nix/store/smm3pswshlf9a205nkijvss0lx6a4z6w-qtlocation-5.4.2/lib/qt5/qml:/nix/store/y88732is70r0kjkf9bv77bbln6askx6b-qtmultimedia-5.4.2/lib/qt5/qml:/nix/store/3kra8shar71r9l3mqqkral9qi46b0ii1-qtsensors-5.4.2/lib/qt5/qml${QML2_IMPORT_PATH:+:}$QML2_IMPORT_PATH
exec -a "$0" /nix/store/y93kl2kpsvqyhdzgkvcws1ahg5qjdvxn-qtcreator-3.4.2/bin/.qtcreator-wrapped "${extraFlagsArray[@]}" "$@"
```
