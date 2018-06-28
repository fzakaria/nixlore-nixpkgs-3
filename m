From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: 2.12.0 -> 2.13.0
Date: Thu, 28 Jun 2018 02:35:29 +0000
Message-ID: <42698.c400892002@nixpkgs.nixlore.dev>
In-Reply-To: <42698@nixpkgs.nixlore.dev>
References: <42698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42698#issuecomment-400892002
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42698&attempt_id=078d5edf-bba4-4edc-911e-edcc66308a98)

Attempted: librealsense

Partial log (click to expand)
```
-- Installing: /nix/store/hqxvxakjgwmcvmywh42vi1q4mbg2pij0-librealsense-2.13.0/lib/cmake/realsense2/realsense2Config.cmake
-- Installing: /nix/store/hqxvxakjgwmcvmywh42vi1q4mbg2pij0-librealsense-2.13.0/lib/cmake/realsense2/realsense2ConfigVersion.cmake
-- Installing: /nix/store/hqxvxakjgwmcvmywh42vi1q4mbg2pij0-librealsense-2.13.0/lib/pkgconfig/realsense2.pc
-- Installing: /nix/store/hqxvxakjgwmcvmywh42vi1q4mbg2pij0-librealsense-2.13.0/lib/librealsense-file.a
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hqxvxakjgwmcvmywh42vi1q4mbg2pij0-librealsense-2.13.0/lib
patching script interpreter paths in /nix/store/hqxvxakjgwmcvmywh42vi1q4mbg2pij0-librealsense-2.13.0
/nix/store/hqxvxakjgwmcvmywh42vi1q4mbg2pij0-librealsense-2.13.0/lib/librealsense2.2.13.0.dylib: fixing dylib
/nix/store/hqxvxakjgwmcvmywh42vi1q4mbg2pij0-librealsense-2.13.0
```
