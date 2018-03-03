From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl_433: init at 51d275c
Date: Sat, 03 Mar 2018 16:42:58 +0000
Message-ID: <36255.c370161567@nixpkgs.nixlore.dev>
In-Reply-To: <36255@nixpkgs.nixlore.dev>
References: <36255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36255#issuecomment-370161567
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36255&attempt_id=b712af0f-88f4-471c-a112-9d8e7e6c920b)

Partial log (click to expand)
```
make[4]: Nothing to be done for 'install-data-hook'.
make[4]: Leaving directory '/private/tmp/nix-build-rtl_433-2018-02-23.drv-0/source'
make[3]: Leaving directory '/private/tmp/nix-build-rtl_433-2018-02-23.drv-0/source'
make[2]: Leaving directory '/private/tmp/nix-build-rtl_433-2018-02-23.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-rtl_433-2018-02-23.drv-0/source'
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/h6c3mx52v8w4bfw4mjrqw1m9dj2xa8rn-rtl_433-2018-02-23/lib  /nix/store/h6c3mx52v8w4bfw4mjrqw1m9dj2xa8rn-rtl_433-2018-02-23/bin
patching script interpreter paths in /nix/store/h6c3mx52v8w4bfw4mjrqw1m9dj2xa8rn-rtl_433-2018-02-23
/nix/store/h6c3mx52v8w4bfw4mjrqw1m9dj2xa8rn-rtl_433-2018-02-23
```
