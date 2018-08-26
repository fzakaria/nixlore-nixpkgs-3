From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go_1_11: init at 1.11 and set as default
Date: Sun, 26 Aug 2018 15:20:51 +0000
Message-ID: <45630.c416046289@nixpkgs.nixlore.dev>
In-Reply-To: <45630@nixpkgs.nixlore.dev>
References: <45630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45630#issuecomment-416046289
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45630&attempt_id=f8a7a3ed-befd-4c04-820e-847df5844295)

Attempted: go_1_11

The following builds were skipped because they don't evaluate on x86_64-darwin: goa, gopherclient

Partial log (click to expand)
```
ok      cmd/vendor/golang.org/x/arch/arm64/arm64asm     0.070s
ok      cmd/vendor/golang.org/x/arch/ppc64/ppc64asm     0.012s
ok      cmd/vendor/golang.org/x/arch/x86/x86asm 0.061s
ok      cmd/vendor/golang.org/x/crypto/ssh/terminal     0.037s
ok      cmd/vendor/golang.org/x/sys/unix        0.428s
ok      cmd/vet 3.562s
ok      cmd/vet/internal/cfg    0.011s
2018/08/26 16:11:20 Failed: exit status 1
builder for '/nix/store/1fs12aapjp8fpzb8znjq5kzna1qb00ld-go-1.11.drv' failed with exit code 1
error: build of '/nix/store/1fs12aapjp8fpzb8znjq5kzna1qb00ld-go-1.11.drv' failed
```
