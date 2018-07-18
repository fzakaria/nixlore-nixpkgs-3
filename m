From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsvm: 3.22 -> 3.23
Date: Wed, 18 Jul 2018 18:44:38 +0000
Message-ID: <43753.c406034533@nixpkgs.nixlore.dev>
In-Reply-To: <43753@nixpkgs.nixlore.dev>
References: <43753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43753#issuecomment-406034533
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43753&attempt_id=425ea76f-9f6e-4c51-9e74-084f52a015cd)

Attempted: libsvm

Partial log (click to expand)
```
        SHARED_LIB_FLAG="-dynamiclib -Wl,-install_name,libsvm.so.2"; \
else \
        SHARED_LIB_FLAG="-shared -Wl,-soname,libsvm.so.2"; \
fi; \
clang++ ${SHARED_LIB_FLAG} svm.o -o libsvm.so.2
installing
post-installation fixup
strip is /nix/store/8axizw5mf6dx7wip65nbkyrmlkhmjhc5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/yc9v1qrhppk6bzg46ka5s731ngr1h50z-libsvm-3.23/lib  /nix/store/yc9v1qrhppk6bzg46ka5s731ngr1h50z-libsvm-3.23/bin
patching script interpreter paths in /nix/store/yc9v1qrhppk6bzg46ka5s731ngr1h50z-libsvm-3.23
```
