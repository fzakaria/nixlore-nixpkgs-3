From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jwm-settings-manager: init at 2018-10-19
Date: Tue, 23 Oct 2018 12:22:38 +0000
Message-ID: <48873.c432223995@nixpkgs.nixlore.dev>
In-Reply-To: <48873@nixpkgs.nixlore.dev>
References: <48873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48873#issuecomment-432223995
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48873&attempt_id=60da7831-db69-4f4b-8a77-dfef1f2f106a)

Attempted: jwm-settings-manager

Partial log (click to expand)
```
                        ^
/nix/store/vdbia3wglg1y6pjshgsy1viz8r0k09bg-xproto-7.0.31/include/X11/X.h:96:13: note: previous definition is here
typedef XID Window;
            ^
1 error generated.
make[2]: *** [CMakeFiles/JSM.dir/build.make:63: CMakeFiles/JSM.dir/src/ui.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:110: CMakeFiles/JSM.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/bvyqdh89161n25hyjk0zgs43nxc8b86i-jwm-settings-manager-2018-10-19.drv' failed with exit code 2
error: build of '/nix/store/bvyqdh89161n25hyjk0zgs43nxc8b86i-jwm-settings-manager-2018-10-19.drv' failed
```
