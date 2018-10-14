From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: 2.15.0 -> 2.16.1
Date: Sun, 14 Oct 2018 14:38:38 +0000
Message-ID: <48411.c429631672@nixpkgs.nixlore.dev>
In-Reply-To: <48411@nixpkgs.nixlore.dev>
References: <48411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48411#issuecomment-429631672
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48411&attempt_id=127cae07-1a48-4fe2-a5f0-b248350c3569)

Attempted: librealsense

Partial log (click to expand)
```
-- Installing: /nix/store/x17vzj336y552ymn65snlfy1r8j07ld2-librealsense-2.16.1/lib/cmake/realsense2/realsense2Config.cmake
-- Installing: /nix/store/x17vzj336y552ymn65snlfy1r8j07ld2-librealsense-2.16.1/lib/cmake/realsense2/realsense2ConfigVersion.cmake
-- Installing: /nix/store/x17vzj336y552ymn65snlfy1r8j07ld2-librealsense-2.16.1/lib/pkgconfig/realsense2.pc
-- Installing: /nix/store/x17vzj336y552ymn65snlfy1r8j07ld2-librealsense-2.16.1/lib/librealsense-file.a
post-installation fixup
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/x17vzj336y552ymn65snlfy1r8j07ld2-librealsense-2.16.1/lib
patching script interpreter paths in /nix/store/x17vzj336y552ymn65snlfy1r8j07ld2-librealsense-2.16.1
/nix/store/x17vzj336y552ymn65snlfy1r8j07ld2-librealsense-2.16.1/lib/librealsense2.2.16.1.dylib: fixing dylib
/nix/store/x17vzj336y552ymn65snlfy1r8j07ld2-librealsense-2.16.1
```
