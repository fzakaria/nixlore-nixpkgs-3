From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium fails to build when NaCl is enabled
Date: Fri, 01 Feb 2019 05:43:03 +0000
Message-ID: <13983.c459613230@nixpkgs.nixlore.dev>
In-Reply-To: <13983@nixpkgs.nixlore.dev>
References: <13983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13983#issuecomment-459613230
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes:

```
[591/592] STAMP obj/v8/v8_init.stamp
[592/592] LINK ./mksnapshot
ninja: Entering directory `out/Release'
[1/3] CC obj/sandbox/linux/chrome_sandbox/process_util_linux.o
[2/3] CC obj/sandbox/linux/chrome_sandbox/sandbox.o
[3/3] LINK ./chrome_sandbox
ninja: Entering directory `out/Release'
ninja: error: '../../native_client/toolchain/linux_x86/pnacl_newlib/bin/x86_64-nacl-objcopy', needed by 'nacl_irt_x86_64.nexe', missing and no known rule to make it
builder for '/nix/store/gjnsjwrm00r8mr4axgnlvz9qsv8ing4s-chromium-72.0.3626.81.drv' failed with exit code 1
cannot build derivation '/nix/store/vkczm6rwp3pikncb3ifk07wiqysdv8yi-chromium-72.0.3626.81.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/16ssq3rrihhj1zs9bl6hqpdmynqyb3yr-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zb51r001azw1rzby6fhca00i0myrqkqs-nixos-system-ra-19.03.git.71426e9.drv': 1 dependencies couldn't be built
error: build of '/nix/store/zb51r001azw1rzby6fhca00i0myrqkqs-nixos-system-ra-19.03.git.71426e9.drv' failed
```
