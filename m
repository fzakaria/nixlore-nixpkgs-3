From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] cmake: don't override cmakeDir when set
Date: Thu, 17 May 2018 16:55:21 +0000
Message-ID: <40687.c389936099@nixpkgs.nixlore.dev>
In-Reply-To: <40687@nixpkgs.nixlore.dev>
References: <40687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40687#issuecomment-389936099
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40687&attempt_id=ed6a609c-30b3-46f6-8fc5-40b06884f9cd)

Attempted: cmake

Partial log (click to expand)
```
shrinking /nix/store/5swiv9yffrx052zmdfis55kwglyb64sl-cmake-3.10.2/bin/cpack
shrinking /nix/store/5swiv9yffrx052zmdfis55kwglyb64sl-cmake-3.10.2/bin/ctest
shrinking /nix/store/5swiv9yffrx052zmdfis55kwglyb64sl-cmake-3.10.2/bin/cmake
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5swiv9yffrx052zmdfis55kwglyb64sl-cmake-3.10.2/bin
patching script interpreter paths in /nix/store/5swiv9yffrx052zmdfis55kwglyb64sl-cmake-3.10.2
/nix/store/5swiv9yffrx052zmdfis55kwglyb64sl-cmake-3.10.2/share/cmake-3.10/Modules/CPack.STGZ_Header.sh.in: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/5swiv9yffrx052zmdfis55kwglyb64sl-cmake-3.10.2/share/cmake-3.10/Modules/Squish4RunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/5swiv9yffrx052zmdfis55kwglyb64sl-cmake-3.10.2/share/cmake-3.10/Modules/SquishRunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/5swiv9yffrx052zmdfis55kwglyb64sl-cmake-3.10.2...
```
