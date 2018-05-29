From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mysql55: 5.5.58 -> 5.5.60; mysql57: 5.7.20 -> 5.7.22
Date: Tue, 29 May 2018 12:38:10 +0000
Message-ID: <41206.c392760720@nixpkgs.nixlore.dev>
In-Reply-To: <41206@nixpkgs.nixlore.dev>
References: <41206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41206#issuecomment-392760720
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41206&attempt_id=41390cbc-90a4-416c-bcc5-4147e7b9036b)

Attempted: mysql55, mysql57

Partial log (click to expand)
```
  case DATA_VARCHAR:
  ^~~~
[ 69%] Linking CXX static library libinnobase_embedded.a
[ 69%] Built target innobase_embedded
[ 69%] Linking CXX static library libinnobase.a
[ 69%] Built target innobase
make[1]: *** [CMakeFiles/Makefile2:4664: libmysqld/CMakeFiles/sql_embedded.dir/all] Error 2
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/2qrw4hbs8790g0m0vnvvybf49c7sjg4i-mysql-5.5.60.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/2qrw4hbs8790g0m0vnvvybf49c7sjg4i-mysql-5.5.60.drv' failed
```
