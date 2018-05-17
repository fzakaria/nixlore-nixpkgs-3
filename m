From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] cmake: don't override cmakeDir when set
Date: Thu, 17 May 2018 16:53:33 +0000
Message-ID: <40687.c389935547@nixpkgs.nixlore.dev>
In-Reply-To: <40687@nixpkgs.nixlore.dev>
References: <40687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40687#issuecomment-389935547
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40687&attempt_id=64976391-2a9d-461c-8683-0f4d7d61a96f)

Attempted: cmake

Partial log (click to expand)
```
shrinking /nix/store/a57cr6qgks9yz7a4mvbbvqwgq1x9rnyf-cmake-3.10.2/bin/cpack
shrinking /nix/store/a57cr6qgks9yz7a4mvbbvqwgq1x9rnyf-cmake-3.10.2/bin/cmake
shrinking /nix/store/a57cr6qgks9yz7a4mvbbvqwgq1x9rnyf-cmake-3.10.2/bin/ctest
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a57cr6qgks9yz7a4mvbbvqwgq1x9rnyf-cmake-3.10.2/bin
patching script interpreter paths in /nix/store/a57cr6qgks9yz7a4mvbbvqwgq1x9rnyf-cmake-3.10.2
/nix/store/a57cr6qgks9yz7a4mvbbvqwgq1x9rnyf-cmake-3.10.2/share/cmake-3.10/Modules/CPack.STGZ_Header.sh.in: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/a57cr6qgks9yz7a4mvbbvqwgq1x9rnyf-cmake-3.10.2/share/cmake-3.10/Modules/Squish4RunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/a57cr6qgks9yz7a4mvbbvqwgq1x9rnyf-cmake-3.10.2/share/cmake-3.10/Modules/SquishRunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/a57cr6qgks9yz7a4mvbbvqwgq1x9rnyf-cmake-3.10.2...
```
