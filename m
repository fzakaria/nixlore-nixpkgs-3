From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentx: init at 2.2.0
Date: Mon, 27 Nov 2017 06:36:29 +0000
Message-ID: <32095.r79073595@nixpkgs.nixlore.dev>
In-Reply-To: <32095@nixpkgs.nixlore.dev>
References: <32095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32095#pullrequestreview-79073595
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
  /nix/store/4dz5lyayvg2vl2hs5s9y3qypbb9v2wdv-qt-5.9.1/lib/cmake/Qt5Gui/Qt5Gui_QICNSPlugin.cmake:4 (_populate_Gui_plugin_properties)
  /nix/store/4dz5lyayvg2vl2hs5s9y3qypbb9v2wdv-qt-5.9.1/lib/cmake/Qt5Gui/Qt5GuiConfig.cmake:164 (include)
  /nix/store/4dz5lyayvg2vl2hs5s9y3qypbb9v2wdv-qt-5.9.1/lib/cmake/Qt5Widgets/Qt5WidgetsConfig.cmake:87 (find_package)
  CMakeLists.txt:66 (find_package)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-opentx-2.2.0.drv-0/source/build/CMakeFiles/CMakeOutput.log".
builder for ‘/nix/store/jcm75s1nvglf3mi87xg0gw8p06qh75ik-opentx-2.2.0.drv’ failed with exit code 1
error: build of ‘/nix/store/jcm75s1nvglf3mi87xg0gw8p06qh75ik-opentx-2.2.0.drv’ failed
```
