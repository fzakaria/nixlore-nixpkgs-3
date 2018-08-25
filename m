From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go_1_11: init at 1.11 and set as default
Date: Sat, 25 Aug 2018 16:51:36 +0000
Message-ID: <45630.c415982243@nixpkgs.nixlore.dev>
In-Reply-To: <45630@nixpkgs.nixlore.dev>
References: <45630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45630#issuecomment-415982243
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45630&attempt_id=46441513-0902-4d98-abf2-f5a7a032e9cb)

Attempted: go_1_11

Partial log (click to expand)
```
ok      cmd/vendor/golang.org/x/arch/arm64/arm64asm     0.072s
ok      cmd/vendor/golang.org/x/arch/ppc64/ppc64asm     0.006s
ok      cmd/vendor/golang.org/x/arch/x86/x86asm 0.059s
ok      cmd/vendor/golang.org/x/crypto/ssh/terminal     0.008s
ok      cmd/vendor/golang.org/x/sys/unix        0.368s
ok      cmd/vet 3.320s
ok      cmd/vet/internal/cfg    0.007s
2018/08/25 17:19:53 Failed: exit status 1
builder for '/nix/store/qqwwvjzbp20lv7k3i1nq3gyiv129kfyr-go-1.11.drv' failed with exit code 1
error: build of '/nix/store/qqwwvjzbp20lv7k3i1nq3gyiv129kfyr-go-1.11.drv' failed
```
