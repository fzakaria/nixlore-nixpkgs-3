From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mruby: init at 1.4.1
Date: Fri, 10 Aug 2018 21:57:15 +0000
Message-ID: <44840.c412217133@nixpkgs.nixlore.dev>
In-Reply-To: <44840@nixpkgs.nixlore.dev>
References: <44840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44840#issuecomment-412217133
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44840&attempt_id=4dced4c7-21ff-4b0b-90e1-7d8154b627d9)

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
builder for '/nix/store/42zxscxi678z56c6jhsahdfy1p4f8swh-mruby-1.4.1.drv' failed with exit code 2
error: build of '/nix/store/42zxscxi678z56c6jhsahdfy1p4f8swh-mruby-1.4.1.drv' failed
```
