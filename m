From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svn-all-fast-export: update patch
Date: Wed, 28 Mar 2018 00:20:31 +0000
Message-ID: <37951.c376717784@nixpkgs.nixlore.dev>
In-Reply-To: <37951@nixpkgs.nixlore.dev>
References: <37951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37951#issuecomment-376717784
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37951&attempt_id=8b70ba85-4466-4eb7-bbcf-90659d0f2eac)

Attempted: gitAndTools.svn-all-fast-export

Partial log (click to expand)
```
cannot build derivation '/nix/store/ic5c7mrbsr4rpyh52y7f4f1li8bzhrsw-apple-framework-AudioToolbox.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/w0ml4m2x79rmq6a7rhxq7z4w1f5wy1y0-harfbuzz-1.7.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/0iir9izq2kfai0r5dgqpcimqknnqwvf5-apple-framework-AppKit.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/1ir4cxrlw81w91zqcmd2dr8432y320ws-harfbuzz-icu-1.7.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/93linh76512jnsqsv3h37wn0xvms5sy8-apple-framework-Cocoa.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/rkgvmkmb7s07ki43ah9j0qpcdpf7mgv5-qtbase-5.10.1.drv': 38 dependencies couldn't be built
cannot build derivation '/nix/store/22532v1i3m432p92daqxxs1hb2wfbg1i-hook.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/6dxlqsf6q4scnflydn778x0h7cwjfq7j-qttools-5.10.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/0w9w3yh38kda7kgbz91rvryfiq9nrx1c-svn-all-fast-export-1.0.11.drv': 7 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/0w9w3yh38kda7kgbz91rvryfiq9nrx1c-svn-all-fast-export-1.0.11.drv' failed
```
