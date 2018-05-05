From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerline-rs: init at 0.1.6
Date: Sat, 05 May 2018 14:30:44 +0000
Message-ID: <40002.c386809642@nixpkgs.nixlore.dev>
In-Reply-To: <40002@nixpkgs.nixlore.dev>
References: <40002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40002#issuecomment-386809642
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40002&attempt_id=58edd3b7-99bb-48b5-809d-d37db337bac8)

Attempted: powerline-rs

Partial log (click to expand)
```
          clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)


error: aborting due to previous error

error: Could not compile `powerline-rs`.

To learn more, run the command again with --verbose.
builder for '/nix/store/jjp9ga55mbylmpa0ajn4yzznai070mqf-powerline-rs-0.1.6.drv' failed with exit code 101
error: build of '/nix/store/jjp9ga55mbylmpa0ajn4yzznai070mqf-powerline-rs-0.1.6.drv' failed
```
