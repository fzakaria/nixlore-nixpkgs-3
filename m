From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx-qt5 fails to build on unstable
Date: Thu, 08 Aug 2019 18:15:33 +0000
Message-ID: <65547.c519630726@nixpkgs.nixlore.dev>
In-Reply-To: <65547@nixpkgs.nixlore.dev>
References: <65547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65547#issuecomment-519630726
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still seems to fail on unstable?

```
-- Installing: /nix/store/fqlmlxc5jr12mg866cpf0wn475bsc471-fcitx-qt5-1.2.3/share/locale/ja/LC_MESSAGES/fcitx-qt5.mo
-- Installing: /nix/store/fqlmlxc5jr12mg866cpf0wn475bsc471-fcitx-qt5-1.2.3/share/locale/ko/LC_MESSAGES/fcitx-qt5.mo
-- Installing: /nix/store/fqlmlxc5jr12mg866cpf0wn475bsc471-fcitx-qt5-1.2.3/share/locale/ru/LC_MESSAGES/fcitx-qt5.mo
-- Installing: /nix/store/fqlmlxc5jr12mg866cpf0wn475bsc471-fcitx-qt5-1.2.3/share/locale/zh_CN/LC_MESSAGES/fcitx-qt5.mo
-- Installing: /nix/store/fqlmlxc5jr12mg866cpf0wn475bsc471-fcitx-qt5-1.2.3/share/locale/zh_TW/LC_MESSAGES/fcitx-qt5.mo
CMake Error at platforminputcontext/cmake_install.cmake:55 (file):
  file cannot create directory:
  /nix/store/683732s7dq6bxrl267lcadl5lvn6i4nh-qtbase-5.12.0/lib/qt-5.12/plugins/platforminputcontexts.
  Maybe need administrative privileges.
Call Stack (most recent call first):
  cmake_install.cmake:47 (include)


make: *** [Makefile:106: install] Error 1
builder for '/nix/store/s9nig4diwgwbzhygfb7naww44c655dnn-fcitx-qt5-1.2.3.drv' failed with exit code 2
```
