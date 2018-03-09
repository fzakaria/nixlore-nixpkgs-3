From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-ares: 1.13.0 -> 1.14.0
Date: Fri, 09 Mar 2018 16:44:47 +0000
Message-ID: <36486.c371868261@nixpkgs.nixlore.dev>
In-Reply-To: <36486@nixpkgs.nixlore.dev>
References: <36486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36486#issuecomment-371868261
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36486&attempt_id=e9f361a3-f8e5-4498-9369-df085351a7d3)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-c-ares-1.14.0.drv-0/c-ares-1.14.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9yp0cvfmv1zsb41q9irf91pbwk0jv6c0-c-ares-1.14.0
shrinking /nix/store/9yp0cvfmv1zsb41q9irf91pbwk0jv6c0-c-ares-1.14.0/lib/libcares.so.2.2.0
gzipping man pages under /nix/store/9yp0cvfmv1zsb41q9irf91pbwk0jv6c0-c-ares-1.14.0/share/man/
strip is /nix/store/y2z2g4n8dsv0isjq36cjn9ldp8h9z3gs-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9yp0cvfmv1zsb41q9irf91pbwk0jv6c0-c-ares-1.14.0/lib 
patching script interpreter paths in /nix/store/9yp0cvfmv1zsb41q9irf91pbwk0jv6c0-c-ares-1.14.0
checking for references to /tmp/nix-build-c-ares-1.14.0.drv-0 in /nix/store/9yp0cvfmv1zsb41q9irf91pbwk0jv6c0-c-ares-1.14.0...
/nix/store/9yp0cvfmv1zsb41q9irf91pbwk0jv6c0-c-ares-1.14.0
```
