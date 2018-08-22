From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subberthehut: init at 20
Date: Wed, 22 Aug 2018 20:59:58 +0000
Message-ID: <45366.c415177958@nixpkgs.nixlore.dev>
In-Reply-To: <45366@nixpkgs.nixlore.dev>
References: <45366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45366#issuecomment-415177958
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45366&attempt_id=a1996bd7-5b37-453b-b498-381363af9597)

Attempted: subberthehut

Partial log (click to expand)
```
build flags: SHELL=/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/bash
/nix/store/1mz81g79pqrivr8bygxmrq6najvp1x73-xmlrpc-c-1.39.12/bin/xmlrpc-c-config: line 64: xml2-config: command not found
/nix/store/7qw2hb02ychpaabvxs2yq16p1cc0i1jc-clang-wrapper-5.0.2/bin/clang -std=gnu99 -Wall -Wextra -pedantic -O2 -D_FORTIFY_SOURCE=2 -I/nix/store/1mz81g79pqrivr8bygxmrq6najvp1x73-xmlrpc-c-1.39.12/include  -I/nix/store/4jdar98fpj9d52hbin9x10pk9b9rnlba-glib-2.56.0-dev/include/glib-2.0 -I/nix/store/69zsc7sg4908xqxww13q33lp9bwak3i7-glib-2.56.0/lib/glib-2.0/include -I/nix/store/dmrdlarqpb28m8k4624y24krigb6rbpi-zlib-1.2.11-dev/include -DVERSION=\"20\"    -c -o subberthehut.o subberthehut.c
/nix/store/1mz81g79pqrivr8bygxmrq6najvp1x73-xmlrpc-c-1.39.12/bin/xmlrpc-c-config: line 64: xml2-config: command not found
/nix/store/7qw2hb02ychpaabvxs2yq16p1cc0i1jc-clang-wrapper-5.0.2/bin/clang   subberthehut.o  -L/nix/store/1mz81g79pqrivr8bygxmrq6najvp1x73-xmlrpc-c-1.39.12/lib   -lxmlrpc_client -lxmlrpc   -lxmlrpc_util -lpthread -L/nix/store/szz3zynmrbi2scksca1xn1ani704xidk-curl-7.61.0/lib -lcurl -lnghttp2 -lssh2 -lssh2 -lssl -lcrypto -lssl -lcrypto -lgssapi_krb5 -lresolv -lz  -L/nix/store/69zsc7sg4908xqxww13q33lp9bwak3i7-glib-2.56.0/lib -L/nix/store/psry9nab69pwi27izxgy41zh7pccniqx-zlib-1.2.11/lib -lglib-2.0 -lz  -o subberthehut
ld: library not found for -lnghttp2
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [<builtin>: subberthehut] Error 1
builder for '/nix/store/h61334f7r8llmz4rh4s3l4s9v6pifjms-subberthehut-20.drv' failed with exit code 2
error: build of '/nix/store/h61334f7r8llmz4rh4s3l4s9v6pifjms-subberthehut-20.drv' failed
```
