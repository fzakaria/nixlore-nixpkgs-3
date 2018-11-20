From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Tue, 20 Nov 2018 14:48:41 +0000
Message-ID: <50835.c440298898@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-440298898
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=d9ba14f4-055e-4807-ace3-8f1d5b881aa8)

Attempted: direnv

Partial log (click to expand)
```
ok      cmd/vendor/golang.org/x/arch/x86/x86asm 0.129s
ok      cmd/vendor/golang.org/x/crypto/ssh/terminal     0.007s
ok      cmd/vendor/golang.org/x/sys/unix        0.388s
ok      cmd/vet 5.771s
ok      cmd/vet/internal/cfg    0.002s
2018/11/20 14:48:40 Failed: exit status 1
builder for '/nix/store/i2br5kxz1acpn9clyd3kavgiz9pysynb-go-1.11.drv' failed with exit code 1
cannot build derivation '/nix/store/fdjrc74abdmavcg5js474h966y7ysvq3-govers-20150109-3b5f175.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kfb42hjh6kd233v3l1bqa74fvh29wy74-direnv-2.17.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/kfb42hjh6kd233v3l1bqa74fvh29wy74-direnv-2.17.0.drv' failed
```
