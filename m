From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cmake: 3.11.2 -> 3.12.1
Date: Mon, 27 Aug 2018 20:15:04 +0000
Message-ID: <44910.c416353645@nixpkgs.nixlore.dev>
In-Reply-To: <44910@nixpkgs.nixlore.dev>
References: <44910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44910#issuecomment-416353645
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44910&attempt_id=a151fcc7-daa3-48b2-a7b6-104a0c46fad2)

Attempted: cmake

Partial log (click to expand)
```
shrinking /nix/store/6cv6kck5gvvzy6mw4nzvy3q3jy6bcwjc-cmake-3.12.1/bin/ctest
shrinking /nix/store/6cv6kck5gvvzy6mw4nzvy3q3jy6bcwjc-cmake-3.12.1/bin/cpack
shrinking /nix/store/6cv6kck5gvvzy6mw4nzvy3q3jy6bcwjc-cmake-3.12.1/bin/cmake
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6cv6kck5gvvzy6mw4nzvy3q3jy6bcwjc-cmake-3.12.1/bin
patching script interpreter paths in /nix/store/6cv6kck5gvvzy6mw4nzvy3q3jy6bcwjc-cmake-3.12.1
/nix/store/6cv6kck5gvvzy6mw4nzvy3q3jy6bcwjc-cmake-3.12.1/share/cmake-3.12/Modules/SquishRunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/6cv6kck5gvvzy6mw4nzvy3q3jy6bcwjc-cmake-3.12.1/share/cmake-3.12/Modules/Squish4RunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/6cv6kck5gvvzy6mw4nzvy3q3jy6bcwjc-cmake-3.12.1/share/cmake-3.12/Modules/CPack.STGZ_Header.sh.in: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/6cv6kck5gvvzy6mw4nzvy3q3jy6bcwjc-cmake-3.12.1...
```
