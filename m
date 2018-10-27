From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql57: 5.7.23 -> 5.7.24
Date: Sat, 27 Oct 2018 11:56:51 +0000
Message-ID: <49221.c433614241@nixpkgs.nixlore.dev>
In-Reply-To: <49221@nixpkgs.nixlore.dev>
References: <49221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49221#issuecomment-433614241
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49221&attempt_id=295fdbd6-ecbc-4e0d-968f-2c74cb83ff38)

Attempted: mysql57

Partial log (click to expand)
```
/nix/store/l9rv7ibbgbb17dwng4n6wj74i4h4h336-protobuf-3.6.1/include/google/protobuf/repeated_field.h:1928:31: error: unknown type name 'noexcept'
    RepeatedPtrField&& other) noexcept
                              ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
make[2]: *** [rapid/plugin/x/CMakeFiles/mysqlxtest.dir/build.make:179: rapid/plugin/x/CMakeFiles/mysqlxtest.dir/mysqlxtest_src/message_formatter.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:4428: rapid/plugin/x/CMakeFiles/mysqlxtest.dir/all] Error 2
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/2dckkwwpbgydxr4jzr5g4hrq1jflmndx-mysql-5.7.24.drv' failed with exit code 2
error: build of '/nix/store/2dckkwwpbgydxr4jzr5g4hrq1jflmndx-mysql-5.7.24.drv' failed
```
