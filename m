From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Tue, 20 Nov 2018 14:32:14 +0000
Message-ID: <50835.c440293430@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-440293430
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=4e61b3d5-84ab-4015-a45e-c1c66c3cb8ce)

Attempted: blsd, go_1_11

Partial log (click to expand)
```
ok      cmd/vendor/golang.org/x/arch/x86/x86asm 0.202s
ok      cmd/vendor/golang.org/x/crypto/ssh/terminal     0.071s
ok      cmd/vendor/golang.org/x/sys/unix        0.444s
ok      cmd/vet 4.065s
ok      cmd/vet/internal/cfg    0.057s
2018/11/20 14:32:13 Failed: exit status 1
builder for '/nix/store/2hc1pb3l8pqcn40q9kbcy4axalamsbla-go-1.11.drv' failed with exit code 1
cannot build derivation '/nix/store/4v4pyf64p65hpmw6yniin2xan6x67ca4-govers-20150109-3b5f175.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dvbzzjn952hdq564wcn6i3vbjfjaqq2p-blsd-2017-07-27.drv': 2 dependencies couldn't be built
error: build of '/nix/store/2hc1pb3l8pqcn40q9kbcy4axalamsbla-go-1.11.drv', '/nix/store/dvbzzjn952hdq564wcn6i3vbjfjaqq2p-blsd-2017-07-27.drv' failed
```
