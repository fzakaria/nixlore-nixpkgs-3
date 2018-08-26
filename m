From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go_1_11: init at 1.11 and set as default
Date: Sun, 26 Aug 2018 15:07:57 +0000
Message-ID: <45630.c416045506@nixpkgs.nixlore.dev>
In-Reply-To: <45630@nixpkgs.nixlore.dev>
References: <45630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45630#issuecomment-416045506
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45630&attempt_id=52258060-c1f6-47ab-9ce5-900d0f16f0b2)

Attempted: go_1_11

Partial log (click to expand)
```
ok      cmd/vendor/golang.org/x/arch/arm64/arm64asm     0.074s
ok      cmd/vendor/golang.org/x/arch/ppc64/ppc64asm     0.008s
ok      cmd/vendor/golang.org/x/arch/x86/x86asm 0.072s
ok      cmd/vendor/golang.org/x/crypto/ssh/terminal     0.008s
ok      cmd/vendor/golang.org/x/sys/unix        0.366s
ok      cmd/vet 3.077s
ok      cmd/vet/internal/cfg    0.015s
2018/08/26 15:58:14 Failed: exit status 1
builder for '/nix/store/1fs12aapjp8fpzb8znjq5kzna1qb00ld-go-1.11.drv' failed with exit code 1
error: build of '/nix/store/1fs12aapjp8fpzb8znjq5kzna1qb00ld-go-1.11.drv' failed
```
