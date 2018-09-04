From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_11: Allow only one of GOARM={5,6,7}
Date: Tue, 04 Sep 2018 09:35:45 +0000
Message-ID: <46031.c418304371@nixpkgs.nixlore.dev>
In-Reply-To: <46031@nixpkgs.nixlore.dev>
References: <46031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46031#issuecomment-418304371
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46031&attempt_id=5dab43e6-2cdc-4cd2-9709-0e835df315d0)

Attempted: go_1_11

Partial log (click to expand)
```
ok      cmd/vendor/golang.org/x/arch/arm64/arm64asm     0.161s
ok      cmd/vendor/golang.org/x/arch/ppc64/ppc64asm     0.007s
ok      cmd/vendor/golang.org/x/arch/x86/x86asm 0.064s
ok      cmd/vendor/golang.org/x/crypto/ssh/terminal     0.017s
ok      cmd/vendor/golang.org/x/sys/unix        0.377s
ok      cmd/vet 3.627s
ok      cmd/vet/internal/cfg    0.006s
2018/09/04 12:06:48 Failed: exit status 1
builder for '/nix/store/3mw5gby3yh54dfb6agx3d22m1f5zlyn9-go-1.11.drv' failed with exit code 1
error: build of '/nix/store/3mw5gby3yh54dfb6agx3d22m1f5zlyn9-go-1.11.drv' failed
```
