From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc6: 6.4.0 -> 6.5.0
Date: Tue, 30 Oct 2018 13:21:34 +0000
Message-ID: <49455.c434298045@nixpkgs.nixlore.dev>
In-Reply-To: <49455@nixpkgs.nixlore.dev>
References: <49455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49455#issuecomment-434298045
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49455&attempt_id=d8b573d4-0450-41f8-90b2-07c18976c067)

Attempted: gcc6

Partial log (click to expand)
```
    fi; \
    chmod a+r ${fix_dir}/syslimits.h; \
  done; \
fi
make[4]: Entering directory '/build/build/prev-gcc'
(cd `${PWDCMD-pwd}`/include-fixed ; \
 tar -cf - .; exit 0) | (cd /build/build/prev-gcc/../gcc/./include-fixed; tar xpf - )
building of '/nix/store/zzy1r8kwz9rq5af6298y97rg3c5ds6yz-gcc-6.5.0.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/ld4lhqv13znfbxb4pp57zcggx0l8ddbf-gcc-wrapper-6.5.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ld4lhqv13znfbxb4pp57zcggx0l8ddbf-gcc-wrapper-6.5.0.drv' failed
```
