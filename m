From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosegarden: 17.04 -> 17.12.1
Date: Wed, 28 Feb 2018 18:28:39 +0000
Message-ID: <36002.c369335635@nixpkgs.nixlore.dev>
In-Reply-To: <36002@nixpkgs.nixlore.dev>
References: <36002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36002#issuecomment-369335635
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36002&attempt_id=67ccf932-2ce3-44d8-9a5d-c11bf7317269)

Partial log (click to expand)
```
[ 80%] Building CXX object src/CMakeFiles/rosegardenprivate.dir/base/parameterpattern/RelativeRamp.cpp.o
[ 80%] Building CXX object src/CMakeFiles/rosegardenprivate.dir/gui/seqmanager/CompositionMapper.cpp.o
[ 80%] Building CXX object src/CMakeFiles/rosegardenprivate.dir/gui/seqmanager/AudioSegmentMapper.cpp.o
[ 80%] Building CXX object src/CMakeFiles/rosegardenprivate.dir/gui/seqmanager/ChannelManager.cpp.o
[ 80%] Building CXX object src/CMakeFiles/rosegardenprivate.dir/commands/segment/PasteConductorDataCommand.cpp.o
[ 81%] Building CXX object src/CMakeFiles/rosegardenprivate.dir/commands/segment/MoveTracksCommand.cpp.o
[ 81%] Building CXX object src/CMakeFiles/rosegardenprivate.dir/commands/segment/PasteRangeCommand.cpp.o
[ 81%] Building CXX object src/CMakeFiles/rosegardenprivate.dir/commands/segment/AudioSegmentSplitCommand.cpp.o
building of '/nix/store/9bswxyxsmgszmccilwjmlpdr40wb789y-rosegarden-17.12.1.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/9bswxyxsmgszmccilwjmlpdr40wb789y-rosegarden-17.12.1.drv' failed
```
