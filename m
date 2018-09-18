From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rhash: 2018-02-05 -> 1.3.6
Date: Tue, 18 Sep 2018 23:26:51 +0000
Message-ID: <46869.c422592178@nixpkgs.nixlore.dev>
In-Reply-To: <46869@nixpkgs.nixlore.dev>
References: <46869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46869#issuecomment-422592178
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46869&attempt_id=5c7e5e60-2e47-4789-bb66-70ba349971ed)

Attempted: python27Packages.murmurhash, python36Packages.murmurhash, cmake

Partial log (click to expand)
```
shrinking /nix/store/75zivx8bgsx4bswrwmir2jia9sj0abrn-cmake-3.12.1/bin/cpack
shrinking /nix/store/75zivx8bgsx4bswrwmir2jia9sj0abrn-cmake-3.12.1/bin/cmake
shrinking /nix/store/75zivx8bgsx4bswrwmir2jia9sj0abrn-cmake-3.12.1/bin/ctest
strip is /nix/store/hbmjbqjmsscaz9mdfm32jrcxasxfihnv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/75zivx8bgsx4bswrwmir2jia9sj0abrn-cmake-3.12.1/bin
patching script interpreter paths in /nix/store/75zivx8bgsx4bswrwmir2jia9sj0abrn-cmake-3.12.1
/nix/store/75zivx8bgsx4bswrwmir2jia9sj0abrn-cmake-3.12.1/share/cmake-3.12/Modules/CPack.STGZ_Header.sh.in: interpreter directive changed from "/bin/sh" to "/nix/store/750jszvdpbf57na1kpmh1dkpw0xah706-bash-4.4-p23/bin/sh"
/nix/store/75zivx8bgsx4bswrwmir2jia9sj0abrn-cmake-3.12.1/share/cmake-3.12/Modules/Squish4RunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/750jszvdpbf57na1kpmh1dkpw0xah706-bash-4.4-p23/bin/sh"
/nix/store/75zivx8bgsx4bswrwmir2jia9sj0abrn-cmake-3.12.1/share/cmake-3.12/Modules/SquishRunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/750jszvdpbf57na1kpmh1dkpw0xah706-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/75zivx8bgsx4bswrwmir2jia9sj0abrn-cmake-3.12.1...
```
