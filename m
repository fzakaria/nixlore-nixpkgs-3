From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jxrlib: init at 1.1
Date: Sun, 11 Nov 2018 20:35:17 +0000
Message-ID: <50247.c437702422@nixpkgs.nixlore.dev>
In-Reply-To: <50247@nixpkgs.nixlore.dev>
References: <50247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50247#issuecomment-437702422
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50247&attempt_id=98885e35-39f6-4bb8-9f42-addd5c9bd265)

Attempted: jxrlib

Partial log (click to expand)
```
      _ParseTifDEValue in JXRTestTif.o
  "_WMPFree", referenced from:
      _PKImageDecode_Release_TIF in JXRTestTif.o
  "_WMPhotoTranscode", referenced from:
      _PKImageEncode_Transcode_WMP in JXRGlueJxr.o
ld: symbol(s) not found for architecture x86_64
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:166: /private/tmp/nix-build-jxrlib-1.1.drv-0/source/build/libjxrglue.so] Error 1
builder for '/nix/store/54kd7rz117sqrhpya57pcczmzmlkzm7y-jxrlib-1.1.drv' failed with exit code 2
error: build of '/nix/store/54kd7rz117sqrhpya57pcczmzmlkzm7y-jxrlib-1.1.drv' failed
```
