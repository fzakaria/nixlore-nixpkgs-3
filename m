From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Tue, 20 Nov 2018 14:40:40 +0000
Message-ID: <50835.c440296102@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-440296102
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=f7a8fd2a-15bb-4dce-9c67-a1683fb33581)

Attempted: blsd, go_1_11

Partial log (click to expand)
```
ok      cmd/vendor/golang.org/x/arch/x86/x86asm 0.072s
ok      cmd/vendor/golang.org/x/crypto/ssh/terminal     0.011s
ok      cmd/vendor/golang.org/x/sys/unix        0.496s
ok      cmd/vet 6.184s
ok      cmd/vet/internal/cfg    0.015s
2018/11/20 15:00:27 Failed: exit status 1
builder for '/nix/store/pjnhbmgpwkz9kq8bwbls0r1gqln6cn02-go-1.11.drv' failed with exit code 1
cannot build derivation '/nix/store/v43kraxq17d7jbkm6hs0gbl679c9wl5z-govers-20150109-3b5f175.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ii5p7y3kp5g118sd6czx8d1ay9300szk-blsd-2017-07-27.drv': 2 dependencies couldn't be built
error: build of '/nix/store/ii5p7y3kp5g118sd6czx8d1ay9300szk-blsd-2017-07-27.drv', '/nix/store/pjnhbmgpwkz9kq8bwbls0r1gqln6cn02-go-1.11.drv' failed
```
