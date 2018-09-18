From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rhash: 2018-02-05 -> 1.3.6
Date: Tue, 18 Sep 2018 23:27:16 +0000
Message-ID: <46869.c422592290@nixpkgs.nixlore.dev>
In-Reply-To: <46869@nixpkgs.nixlore.dev>
References: <46869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46869#issuecomment-422592290
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46869&attempt_id=b862ae02-973a-4022-a082-67175eae01bb)

Attempted: python27Packages.murmurhash, python36Packages.murmurhash, cmake

Partial log (click to expand)
```
shrinking /nix/store/r8vbig3wa37i71pf3c9xsy3j60db8dsp-cmake-3.12.1/bin/cpack
shrinking /nix/store/r8vbig3wa37i71pf3c9xsy3j60db8dsp-cmake-3.12.1/bin/ctest
shrinking /nix/store/r8vbig3wa37i71pf3c9xsy3j60db8dsp-cmake-3.12.1/bin/cmake
strip is /nix/store/842p712rvbhidp5bzvd5q9dkjpxrnhid-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r8vbig3wa37i71pf3c9xsy3j60db8dsp-cmake-3.12.1/bin
patching script interpreter paths in /nix/store/r8vbig3wa37i71pf3c9xsy3j60db8dsp-cmake-3.12.1
/nix/store/r8vbig3wa37i71pf3c9xsy3j60db8dsp-cmake-3.12.1/share/cmake-3.12/Modules/CPack.STGZ_Header.sh.in: interpreter directive changed from "/bin/sh" to "/nix/store/1lgzhz3pk4g6219lrbjhh9bsrkz5cp83-bash-4.4-p23/bin/sh"
/nix/store/r8vbig3wa37i71pf3c9xsy3j60db8dsp-cmake-3.12.1/share/cmake-3.12/Modules/Squish4RunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/1lgzhz3pk4g6219lrbjhh9bsrkz5cp83-bash-4.4-p23/bin/sh"
/nix/store/r8vbig3wa37i71pf3c9xsy3j60db8dsp-cmake-3.12.1/share/cmake-3.12/Modules/SquishRunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/1lgzhz3pk4g6219lrbjhh9bsrkz5cp83-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/r8vbig3wa37i71pf3c9xsy3j60db8dsp-cmake-3.12.1...
```
