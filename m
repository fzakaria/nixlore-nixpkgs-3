From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libphonenumber: init at 8.9.9
Date: Thu, 12 Jul 2018 05:23:08 +0000
Message-ID: <43397.c404392919@nixpkgs.nixlore.dev>
In-Reply-To: <43397@nixpkgs.nixlore.dev>
References: <43397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43397#issuecomment-404392919
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43397&attempt_id=104bc6ca-03ac-4049-8ce7-7cbb67c3e790)

Attempted: phonenumber

Partial log (click to expand)
```
      ^~~~~~~~~~~~~
/nix/store/qz17zdv0hxangjzb6sbswnxnb6d076dh-icu4c-59.1-dev/include/unicode/unistr.h:3180:7: error: delegating constructors are permitted only in C++11
      UnicodeString(Char16Ptr(buffer), buffLength, buffCapacity) {}
      ^~~~~~~~~~~~~
3 errors generated.
make[2]: *** [CMakeFiles/geocoding.dir/build.make:359: CMakeFiles/geocoding.dir/src/phonenumbers/geocoding/phonenumber_offline_geocoder.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:423: CMakeFiles/geocoding.dir/all] Error 2
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/l0k6dyz3kjwy6xw9658cdccbj432zqi4-phonenumber-8.9.9.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/l0k6dyz3kjwy6xw9658cdccbj432zqi4-phonenumber-8.9.9.drv' failed
```
