From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation of iterm2 fails with "ld: unknown option: -isysroot"
Date: Mon, 02 Aug 2021 18:24:55 +0000
Message-ID: <35412.c891238257@nixpkgs.nixlore.dev>
In-Reply-To: <35412@nixpkgs.nixlore.dev>
References: <35412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35412#issuecomment-891238257
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still broken (iterm2-3.3.9):
```
/var/folders/wf/qxrs82v946n91pb5s71n3dy80000gp/T/nix-build-iterm2-3.3.9.drv-0/source/sources/DVRDecoder.m:235:34: error: expected ';' after top level declarator
static BOOL NS_WARN_UNUSED_RESULT SafeIncr(int summand, int addend, int *sum) {
                                 ^
                                 ;
...
/var/folders/wf/qxrs82v946n91pb5s71n3dy80000gp/T/nix-build-iterm2-3.3.9.drv-0/source/sources/DVRDecoder.m:313:1: error: missing '@end'
^
...
1 warning and 2 errors generated.
...

** BUILD FAILED **
```
