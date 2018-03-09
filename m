From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsvm: 3.20 -> 3.22
Date: Fri, 09 Mar 2018 07:37:11 +0000
Message-ID: <36613.c371736598@nixpkgs.nixlore.dev>
In-Reply-To: <36613@nixpkgs.nixlore.dev>
References: <36613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36613#issuecomment-371736598
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36613&attempt_id=8c2c5a23-6e98-4192-817c-031e145631fb)

Partial log (click to expand)
```
	SHARED_LIB_FLAG="-dynamiclib -Wl,-install_name,libsvm.so.2"; \
else \
	SHARED_LIB_FLAG="-shared -Wl,-soname,libsvm.so.2"; \
fi; \
clang++ ${SHARED_LIB_FLAG} svm.o -o libsvm.so.2
installing
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/k9bmmangbnrm5iyi4mr42jmyddi4lrik-libsvm-3.22/lib  /nix/store/k9bmmangbnrm5iyi4mr42jmyddi4lrik-libsvm-3.22/bin
patching script interpreter paths in /nix/store/k9bmmangbnrm5iyi4mr42jmyddi4lrik-libsvm-3.22
```
