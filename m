From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: 5.11.0 -> 5.11.1
Date: Mon, 25 Jun 2018 17:10:32 +0000
Message-ID: <42351.c400026413@nixpkgs.nixlore.dev>
In-Reply-To: <42351@nixpkgs.nixlore.dev>
References: <42351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42351#issuecomment-400026413
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42351&attempt_id=4bcb0db2-39b8-4d26-bde9-c3de3ffb6255)

Attempted: qt511.qmake, qt511.qttools

Partial log (click to expand)
```
fixQtModulePaths: Fixing module paths in `/nix/store/68wpm5zf5a53naxc4bl935pzjgjbh739-qttools-5.11.1-dev/mkspecs/modules/qt_lib_designer.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/68wpm5zf5a53naxc4bl935pzjgjbh739-qttools-5.11.1-dev/mkspecs/modules/qt_lib_uitools_private.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/68wpm5zf5a53naxc4bl935pzjgjbh739-qttools-5.11.1-dev/mkspecs/modules/qt_lib_designercomponents_private.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/68wpm5zf5a53naxc4bl935pzjgjbh739-qttools-5.11.1-dev/mkspecs/modules/qt_lib_help_private.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/68wpm5zf5a53naxc4bl935pzjgjbh739-qttools-5.11.1-dev/mkspecs/modules/qt_lib_help.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/68wpm5zf5a53naxc4bl935pzjgjbh739-qttools-5.11.1-dev/mkspecs/modules/qt_lib_uitools.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/68wpm5zf5a53naxc4bl935pzjgjbh739-qttools-5.11.1-dev/mkspecs/modules/qt_lib_uiplugin.pri'...
postPatchMkspecs
/nix/store/gwxsr6a86whpblzbw74fbvc4q885kv9p-hook
/nix/store/h2y6ab2dh802q5kqx1n8n6f0a48p64f4-qttools-5.11.1
```
