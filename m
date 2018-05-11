From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skrooge: 2.12.0 -> 2.13.0
Date: Fri, 11 May 2018 09:13:40 +0000
Message-ID: <40325.c388308628@nixpkgs.nixlore.dev>
In-Reply-To: <40325@nixpkgs.nixlore.dev>
References: <40325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40325#issuecomment-388308628
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40325&attempt_id=76149e0d-35d0-491b-a058-2ef4ae29246d)

Attempted: skrooge

Partial log (click to expand)
```
[4738/17529] CXX obj/third_party/icu/bundled_icuuc/uhash_us.o
[4739/17529] CXX obj/third_party/icu/bundled_icuuc/ucurr.o
[4740/17529] CXX obj/third_party/icu/bundled_icuuc/uiter.o
[4741/17529] CXX obj/third_party/icu/bundled_icuuc/udata.o
[4742/17529] CXX obj/third_party/icu/bundled_icuuc/ustr_cnv.o
[4743/17529] AR obj/third_party/angle/libtranslator.a
[4744/17529] CXX obj/third_party/icu/bundled_icuuc/ulistformatter.o
building of '/nix/store/j8zfhsjxn7vkm8lzps9202wa0skjnygx-qtwebengine-5.10.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/47213805xyssc1l94mfrpbjiqn2d3z1i-skrooge-2.13.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/47213805xyssc1l94mfrpbjiqn2d3z1i-skrooge-2.13.0.drv' failed
```
