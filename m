From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mruby: init at 1.4.1
Date: Thu, 09 Aug 2018 21:20:58 +0000
Message-ID: <44840.c411901428@nixpkgs.nixlore.dev>
In-Reply-To: <44840@nixpkgs.nixlore.dev>
References: <44840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44840#issuecomment-411901428
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44840&attempt_id=fd37e89c-6b9d-4b15-8758-bd170a7b438b)

Attempted: mruby

Partial log (click to expand)
```
      MRBC mrblib/kernel.rb
      MRBC mrblib/numeric.rb
      MRBC mrblib/range.rb
      MRBC mrblib/string.rb
rake aborted!
exit

make: *** [Makefile:8: all] Error 1
builder for '/nix/store/ww8bjc1378kmm32kl4qds4z41b0xr8rl-mruby-1.4.1.drv' failed with exit code 2
error: build of '/nix/store/ww8bjc1378kmm32kl4qds4z41b0xr8rl-mruby-1.4.1.drv' failed
```
