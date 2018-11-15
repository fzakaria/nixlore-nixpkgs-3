From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libva{,-utils}: 2.1.0 -> 2.3.0, bump vaapiIntel to 2.2.0 since no 2.3.0
Date: Thu, 15 Nov 2018 07:47:53 +0000
Message-ID: <49493.c438948038@nixpkgs.nixlore.dev>
In-Reply-To: <49493@nixpkgs.nixlore.dev>
References: <49493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49493#issuecomment-438948038
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49493&attempt_id=e5b21a25-38de-4321-b93f-eae14847c3e8)

Attempted: libva, libva-utils

The following builds were skipped because they don't evaluate on aarch64-linux: intel-gpu-tools, vaapiIntel

Partial log (click to expand)
```
shrinking /nix/store/7xi8ah8fshjbd9gwd1m0xw0c33w9c374-libva-utils-2.3.0/bin/mpeg2vaenc
shrinking /nix/store/7xi8ah8fshjbd9gwd1m0xw0c33w9c374-libva-utils-2.3.0/bin/avcenc
shrinking /nix/store/7xi8ah8fshjbd9gwd1m0xw0c33w9c374-libva-utils-2.3.0/bin/loadjpeg
shrinking /nix/store/7xi8ah8fshjbd9gwd1m0xw0c33w9c374-libva-utils-2.3.0/bin/mpeg2vldemo
strip is /nix/store/s2azzxwmnjql93c8xwrdhp48xrmki1yz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7xi8ah8fshjbd9gwd1m0xw0c33w9c374-libva-utils-2.3.0/bin
patching script interpreter paths in /nix/store/7xi8ah8fshjbd9gwd1m0xw0c33w9c374-libva-utils-2.3.0
checking for references to /build in /nix/store/7xi8ah8fshjbd9gwd1m0xw0c33w9c374-libva-utils-2.3.0...
/nix/store/965nj232sy3b3jqj76cr7nfp0arn6f3c-libva-2.3.0-dev
/nix/store/7xi8ah8fshjbd9gwd1m0xw0c33w9c374-libva-utils-2.3.0
```
