From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] HybridReverb2: init at 2.1.1
Date: Thu, 01 Nov 2018 18:47:11 +0000
Message-ID: <49080.c435145172@nixpkgs.nixlore.dev>
In-Reply-To: <49080@nixpkgs.nixlore.dev>
References: <49080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49080#issuecomment-435145172
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49080&attempt_id=eb80e874-229f-4e10-8f98-beb48ff9bcbd)

Attempted: hybridreverb2

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/h9h693xysbsjfpkn00k7kzl00r6g48f3-HybridReverb2-2.1.1
shrinking /nix/store/h9h693xysbsjfpkn00k7kzl00r6g48f3-HybridReverb2-2.1.1/bin/HybridReverb2
shrinking /nix/store/h9h693xysbsjfpkn00k7kzl00r6g48f3-HybridReverb2-2.1.1/lib/lv2/HybridReverb2.lv2/HybridReverb2_LV2.so
shrinking /nix/store/h9h693xysbsjfpkn00k7kzl00r6g48f3-HybridReverb2-2.1.1/lib/vst/HybridReverb2_VST2.so
gzipping man pages under /nix/store/h9h693xysbsjfpkn00k7kzl00r6g48f3-HybridReverb2-2.1.1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h9h693xysbsjfpkn00k7kzl00r6g48f3-HybridReverb2-2.1.1/lib  /nix/store/h9h693xysbsjfpkn00k7kzl00r6g48f3-HybridReverb2-2.1.1/bin
patching script interpreter paths in /nix/store/h9h693xysbsjfpkn00k7kzl00r6g48f3-HybridReverb2-2.1.1
checking for references to /build in /nix/store/h9h693xysbsjfpkn00k7kzl00r6g48f3-HybridReverb2-2.1.1...
/nix/store/h9h693xysbsjfpkn00k7kzl00r6g48f3-HybridReverb2-2.1.1
```
