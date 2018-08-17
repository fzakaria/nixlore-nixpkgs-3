From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] di: 4.46 -> 4.47
Date: Fri, 17 Aug 2018 12:47:24 +0000
Message-ID: <45252.c413854524@nixpkgs.nixlore.dev>
In-Reply-To: <45252@nixpkgs.nixlore.dev>
References: <45252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45252#issuecomment-413854524
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45252&attempt_id=e36b6d5c-83a6-4f91-a489-34657f43e2a9)

Attempted: di

Partial log (click to expand)
```
make[1]: Leaving directory '/build/di-4.47'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5sxzvq5p3h8a3vhag7r0rr937jv71y6r-di-4.47
shrinking /nix/store/5sxzvq5p3h8a3vhag7r0rr937jv71y6r-di-4.47/bin/di
gzipping man pages under /nix/store/5sxzvq5p3h8a3vhag7r0rr937jv71y6r-di-4.47/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5sxzvq5p3h8a3vhag7r0rr937jv71y6r-di-4.47/bin
patching script interpreter paths in /nix/store/5sxzvq5p3h8a3vhag7r0rr937jv71y6r-di-4.47
checking for references to /build in /nix/store/5sxzvq5p3h8a3vhag7r0rr937jv71y6r-di-4.47...
/nix/store/5sxzvq5p3h8a3vhag7r0rr937jv71y6r-di-4.47
```
