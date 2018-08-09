From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: enable working, fix fixable, disable broken tests
Date: Thu, 09 Aug 2018 15:35:29 +0000
Message-ID: <44739.c411800616@nixpkgs.nixlore.dev>
In-Reply-To: <44739@nixpkgs.nixlore.dev>
References: <44739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44739#issuecomment-411800616
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44739&attempt_id=d7c7cb67-6a31-4aab-b205-501d317589f1)

Attempted: jdupes, libbytesize, libndctl, pango, pmount, qt5.qtwebkit, texinfo, volume_key

Partial log (click to expand)
```
[ 61%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/style/StyleChange.cpp.o
[ 61%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/style/StyleSharingResolver.cpp.o
[ 61%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/style/RenderTreePosition.cpp.o
[ 61%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/style/InlineTextBoxStyle.cpp.o
[ 61%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/style/StyleTreeResolver.cpp.o
[ 61%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/style/IdChangeInvalidation.cpp.o
[ 61%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/style/ClassChangeInvalidation.cpp.o
[ 61%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/svg/SVGToOTFFontConversion.cpp.o
building of '/nix/store/9kwq29qihd3bg06q4s6f6bv5x6n9pv3a-qtwebkit-5.212-alpha-01-26-2018.drv' timed out after 3600 seconds
error: build of '/nix/store/9kwq29qihd3bg06q4s6f6bv5x6n9pv3a-qtwebkit-5.212-alpha-01-26-2018.drv', '/nix/store/dwbwwk2cdg74xp3drrap2qdcqflc62vn-pmount-0.9.23.drv', '/nix/store/gnzbhip8zql2nc55yywv2p3mbirafh7z-libndctl-61.2.drv', '/nix/store/rsg4hxa7gky0x5sxykynrx0z24mps7zk-volume_key-0.3.11.drv' failed
```
