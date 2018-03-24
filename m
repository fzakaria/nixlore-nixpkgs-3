From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: 1.0.61.1 -> 1.1.70.0
Date: Sat, 24 Mar 2018 19:57:18 +0000
Message-ID: <37684.c375920534@nixpkgs.nixlore.dev>
In-Reply-To: <37684@nixpkgs.nixlore.dev>
References: <37684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37684#issuecomment-375920534
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37684&attempt_id=95451fdc-0743-4da9-929e-4a69380e7cda)

Attempted: vulkan-loader

Partial log (click to expand)
```
checking for references to /build in /nix/store/zqm3pxn9wf9bki4k6yx4aqxn9smx0791-vulkan-loader-1.1.70.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/ss8y0wsr3whl9ylrz9m8map30i0vqi0h-vulkan-loader-1.1.70.0-demos
shrinking /nix/store/ss8y0wsr3whl9ylrz9m8map30i0vqi0h-vulkan-loader-1.1.70.0-demos/bin/.cube-wrapped
shrinking /nix/store/ss8y0wsr3whl9ylrz9m8map30i0vqi0h-vulkan-loader-1.1.70.0-demos/bin/.cubepp-wrapped
shrinking /nix/store/ss8y0wsr3whl9ylrz9m8map30i0vqi0h-vulkan-loader-1.1.70.0-demos/bin/smoketest
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ss8y0wsr3whl9ylrz9m8map30i0vqi0h-vulkan-loader-1.1.70.0-demos/bin
patching script interpreter paths in /nix/store/ss8y0wsr3whl9ylrz9m8map30i0vqi0h-vulkan-loader-1.1.70.0-demos
checking for references to /build in /nix/store/ss8y0wsr3whl9ylrz9m8map30i0vqi0h-vulkan-loader-1.1.70.0-demos...
/nix/store/7f7yxwc04a3f4a2y5284i0lg2bp8ja0d-vulkan-loader-1.1.70.0
```
