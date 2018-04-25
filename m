From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] soapysdr+plugins: init at 0.6.1
Date: Wed, 25 Apr 2018 23:31:07 +0000
Message-ID: <39504.c384465598@nixpkgs.nixlore.dev>
In-Reply-To: <39504@nixpkgs.nixlore.dev>
References: <39504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39504#issuecomment-384465598
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39504&attempt_id=2e83a5d9-141b-4074-a182-53cc8bf600dc)

Attempted: soapysdr-with-plugins, soapysdr, soapyuhd, soapybladerf, soapyairspy, welle-io, soapyremote, soapyhackrf, limesuite

Partial log (click to expand)
```
                 from /build/source/build/welle-io_autogen/UVLADIE3JM/../../../src/CRadioController.h:39,
                 from /build/source/build/welle-io_autogen/UVLADIE3JM/moc_CRadioController.cpp:9,
                 from /build/source/build/welle-io_autogen/mocs_compilation.cpp:2:
/build/source/src/DabConstants.h:54:17: note: #pragma message: Git hash is not defined! Set it to "unknown"
 #pragma message "Git hash is not defined! Set it to \"unknown\""
                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make[1]: *** [CMakeFiles/Makefile2:100: CMakeFiles/welle-io.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/0qz0kdi8z772rp3ggkncx9wp5www3l2r-welle-io-1.0-rc2.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/0qz0kdi8z772rp3ggkncx9wp5www3l2r-welle-io-1.0-rc2.drv' failed
```
