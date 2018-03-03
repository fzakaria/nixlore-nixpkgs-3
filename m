From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl_433: init at 51d275c
Date: Sat, 03 Mar 2018 16:42:23 +0000
Message-ID: <36255.c370161514@nixpkgs.nixlore.dev>
In-Reply-To: <36255@nixpkgs.nixlore.dev>
References: <36255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36255#issuecomment-370161514
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36255&attempt_id=f3e1f187-d2e7-4b40-9ad5-0cc4193f3ef6)

Partial log (click to expand)
```
make[2]: Leaving directory '/tmp/nix-build-rtl_433-2018-02-23.drv-0/source'
make[1]: Leaving directory '/tmp/nix-build-rtl_433-2018-02-23.drv-0/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ah42pcmfcbh1k8sc12baz07684h5iz3q-rtl_433-2018-02-23
shrinking /nix/store/ah42pcmfcbh1k8sc12baz07684h5iz3q-rtl_433-2018-02-23/bin/rtl_433
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ah42pcmfcbh1k8sc12baz07684h5iz3q-rtl_433-2018-02-23/lib  /nix/store/ah42pcmfcbh1k8sc12baz07684h5iz3q-rtl_433-2018-02-23/bin 
patching script interpreter paths in /nix/store/ah42pcmfcbh1k8sc12baz07684h5iz3q-rtl_433-2018-02-23
checking for references to /tmp/nix-build-rtl_433-2018-02-23.drv-0 in /nix/store/ah42pcmfcbh1k8sc12baz07684h5iz3q-rtl_433-2018-02-23...
/nix/store/ah42pcmfcbh1k8sc12baz07684h5iz3q-rtl_433-2018-02-23
```
