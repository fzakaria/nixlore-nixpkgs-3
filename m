From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: 0.23.10 -> 0.23.11
Date: Thu, 31 May 2018 01:38:30 +0000
Message-ID: <41271.c393373924@nixpkgs.nixlore.dev>
In-Reply-To: <41271@nixpkgs.nixlore.dev>
References: <41271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41271#issuecomment-393373924
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41271&attempt_id=d4b445c2-bc3e-4f6b-8a87-56866c330161)

Attempted: p11-kit

Partial log (click to expand)
```
extern locale_t p11_message_locale;
       ^
1 error generated.
make[2]: *** [Makefile:3344: common/debug.lo] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-p11-kit-0.23.11.drv-0/source'
make[1]: *** [Makefile:4401: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-p11-kit-0.23.11.drv-0/source'
make: *** [Makefile:2152: all] Error 2
builder for '/nix/store/fnzysi07zjijbcnkbkinp2dn8zyrf18a-p11-kit-0.23.11.drv' failed with exit code 2
error: build of '/nix/store/fnzysi07zjijbcnkbkinp2dn8zyrf18a-p11-kit-0.23.11.drv' failed
```
