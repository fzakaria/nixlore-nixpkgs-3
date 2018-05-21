From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: 2.11.0 -> 2.11.1
Date: Mon, 21 May 2018 00:11:31 +0000
Message-ID: <40851.c390523697@nixpkgs.nixlore.dev>
In-Reply-To: <40851@nixpkgs.nixlore.dev>
References: <40851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40851#issuecomment-390523697
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40851&attempt_id=61d4b08c-b725-4f95-89c5-070e2f65421f)

Attempted: librealsense

Partial log (click to expand)
```
-- Installing: /nix/store/mxpi08j8n1yy8qml099ql3qqzc5133px-librealsense-2.11.1/lib/cmake/realsense2/realsense2Config.cmake
-- Installing: /nix/store/mxpi08j8n1yy8qml099ql3qqzc5133px-librealsense-2.11.1/lib/cmake/realsense2/realsense2ConfigVersion.cmake
-- Installing: /nix/store/mxpi08j8n1yy8qml099ql3qqzc5133px-librealsense-2.11.1/lib/pkgconfig/realsense2.pc
-- Installing: /nix/store/mxpi08j8n1yy8qml099ql3qqzc5133px-librealsense-2.11.1/lib/librealsense-file.a
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mxpi08j8n1yy8qml099ql3qqzc5133px-librealsense-2.11.1/lib
patching script interpreter paths in /nix/store/mxpi08j8n1yy8qml099ql3qqzc5133px-librealsense-2.11.1
/nix/store/mxpi08j8n1yy8qml099ql3qqzc5133px-librealsense-2.11.1/lib/librealsense2.2.11.1.dylib: fixing dylib
/nix/store/mxpi08j8n1yy8qml099ql3qqzc5133px-librealsense-2.11.1
```
