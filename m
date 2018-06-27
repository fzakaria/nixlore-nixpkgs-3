From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firebird-emu: init at 1.4
Date: Wed, 27 Jun 2018 19:11:58 +0000
Message-ID: <42663.c400796974@nixpkgs.nixlore.dev>
In-Reply-To: <42663@nixpkgs.nixlore.dev>
References: <42663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42663#issuecomment-400796974
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42663&attempt_id=0d04ddb5-0a8f-412b-ac5e-177583f41bce)

Attempted: firebird-emu

Partial log (click to expand)
```
      wha_miss in asmcode_x86_64.o
     (maybe you meant: write_half_asm)
  "write_word", referenced from:
      wwa_miss in asmcode_x86_64.o
     (maybe you meant: write_word_asm)
ld: symbol(s) not found for architecture x86_64
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:345: firebird-emu.app/Contents/MacOS/firebird-emu] Error 1
builder for '/nix/store/aw598q4z52m0rr36h5q6hjlkrs9kmwbp-firebird-emu-1.4.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/aw598q4z52m0rr36h5q6hjlkrs9kmwbp-firebird-emu-1.4.drv' failed
```
