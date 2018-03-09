From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmysqlconnectorcpp: 1.1.7 -> 1.1.9
Date: Fri, 09 Mar 2018 06:45:22 +0000
Message-ID: <36609.c371728114@nixpkgs.nixlore.dev>
In-Reply-To: <36609@nixpkgs.nixlore.dev>
References: <36609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36609#issuecomment-371728114
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36609&attempt_id=18dd6143-b42c-48cc-ace3-5325d3b5a086)

Partial log (click to expand)
```
[ 25%] Building CXX object driver/CMakeFiles/mysqlcppconn.dir/nativeapi/library_loader.cpp.o
[ 25%] Building CXX object driver/CMakeFiles/mysqlcppconn.dir/nativeapi/mysql_native_driver_wrapper.cpp.o
[ 26%] Building CXX object driver/CMakeFiles/mysqlcppconn.dir/nativeapi/mysql_native_connection_wrapper.cpp.o
[ 27%] Building CXX object driver/CMakeFiles/mysqlcppconn.dir/nativeapi/mysql_native_statement_wrapper.cpp.o
[ 27%] Building CXX object driver/CMakeFiles/mysqlcppconn.dir/nativeapi/mysql_native_resultset_wrapper.cpp.o
make[2]: *** No rule to make target '/nix/store/nsaxsh0s4d3m5rv04nc62j35d6imzws6-mysql-5.7.20/lib/libmysqlclient_r.so', needed by 'driver/libmysqlcppconn.7.1.1.9.dylib'.  Stop.
make[1]: *** [CMakeFiles/Makefile2:143: driver/CMakeFiles/mysqlcppconn.dir/all] Error 2
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/i6hda93kzf8yy0z5d6id22h2va426axf-libmysqlconnectorcpp-1.1.9.drv' failed with exit code 2
error: build of '/nix/store/i6hda93kzf8yy0z5d6id22h2va426axf-libmysqlconnectorcpp-1.1.9.drv' failed
```
