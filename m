From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wesnoth: 1.14.3 -> 1.14.4
Date: Wed, 08 Aug 2018 06:28:39 +0000
Message-ID: <44671.c411300321@nixpkgs.nixlore.dev>
In-Reply-To: <44671@nixpkgs.nixlore.dev>
References: <44671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44671#issuecomment-411300321
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44671&attempt_id=6505f901-4406-48c5-865c-cc1c1fc39154)

Attempted: wesnoth

Partial log (click to expand)
```
[ 97%] Building CXX object src/CMakeFiles/wesnoth-widgets.dir/gui/widgets/panel.cpp.o
[ 97%] Building CXX object src/CMakeFiles/wesnoth-widgets.dir/gui/widgets/password_box.cpp.o
[ 97%] Building CXX object src/CMakeFiles/wesnoth-widgets.dir/gui/widgets/progress_bar.cpp.o
[ 97%] Building CXX object src/CMakeFiles/wesnoth-widgets.dir/gui/widgets/repeating_button.cpp.o
[ 97%] Building CXX object src/CMakeFiles/wesnoth-widgets.dir/gui/widgets/scroll_label.cpp.o
[ 97%] Building CXX object src/CMakeFiles/wesnoth-widgets.dir/gui/widgets/scrollbar_panel.cpp.o
[ 97%] Building CXX object src/CMakeFiles/wesnoth-widgets.dir/gui/widgets/size_lock.cpp.o
[ 98%] Building CXX object src/CMakeFiles/wesnoth-widgets.dir/gui/widgets/slider.cpp.o
building of '/nix/store/zph1indwxg657cck8rbxjg9ipzfmhrf9-wesnoth-1.14.4.drv' timed out after 1800 seconds
error: build of '/nix/store/zph1indwxg657cck8rbxjg9ipzfmhrf9-wesnoth-1.14.4.drv' failed
```
