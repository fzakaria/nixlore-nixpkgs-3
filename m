From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsStatic.grpc fails to build
Date: Fri, 03 Jan 2020 12:34:55 +0000
Message-ID: <76876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76876
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
Scanning dependencies of target check_epollexclusive
make[2]: *** No rule to make target '/nix/store/1m5vxadca7glcsmxi9haraj8iwjf5fsr-c-ares-1.15.0-x86_64-unknown-linux-musl/lib/libcares.so', needed by 'check_epollexclusive'.  Stop.
make[2]: *** Waiting for unfinished jobs....
[ 66%] Building C object CMakeFiles/check_epollexclusive.dir/test/build/check_epollexclusive.c.o
make[1]: *** [CMakeFiles/Makefile2:621: CMakeFiles/check_epollexclusive.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
```

nixpkgs at fb0da935095f6e7a194d1ec05c7355e8d47fed0c
Note I also had applied the diff from https://github.com/NixOS/nixpkgs/issues/76873#issuecomment-570552787

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76876
