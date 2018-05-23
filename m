From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whois: 5.3.0 -> 5.3.1
Date: Wed, 23 May 2018 01:20:56 +0000
Message-ID: <40948.c391190184@nixpkgs.nixlore.dev>
In-Reply-To: <40948@nixpkgs.nixlore.dev>
References: <40948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40948#issuecomment-391190184
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40948&attempt_id=ddebf500-d028-4658-b741-19f8977ea849)

Attempted: whois

Partial log (click to expand)
```
  "_iconv_close", referenced from:
      _simple_recode_iconv_close in simple_recode.o
     (maybe you meant: _simple_recode_iconv_close)
  "_iconv_open", referenced from:
      _recode_fputs in simple_recode.o
ld: symbol(s) not found for architecture x86_64
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:75: whois] Error 1
builder for '/nix/store/jkw2jd1kznhr370079k5a3z4ighwqpy1-whois-5.3.1.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/jkw2jd1kznhr370079k5a3z4ighwqpy1-whois-5.3.1.drv' failed
```
