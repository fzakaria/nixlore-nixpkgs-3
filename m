From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] most: 5.0.0 -> 5.0.0a
Date: Sat, 17 Mar 2018 07:43:40 +0000
Message-ID: <37227.c373901554@nixpkgs.nixlore.dev>
In-Reply-To: <37227@nixpkgs.nixlore.dev>
References: <37227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37227#issuecomment-373901554
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37227&attempt_id=7b31616a-04fd-4325-b67a-b693aa2d322c)

Attempted: most

Partial log (click to expand)
```
make[1]: Leaving directory '/build/most-5.0.0a/src'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m7njq1hkg6p1jbxq7k7a5skghgh5z854-most-5.0.0a
shrinking /nix/store/m7njq1hkg6p1jbxq7k7a5skghgh5z854-most-5.0.0a/bin/most
gzipping man pages under /nix/store/m7njq1hkg6p1jbxq7k7a5skghgh5z854-most-5.0.0a/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/m7njq1hkg6p1jbxq7k7a5skghgh5z854-most-5.0.0a/bin
patching script interpreter paths in /nix/store/m7njq1hkg6p1jbxq7k7a5skghgh5z854-most-5.0.0a
checking for references to /build in /nix/store/m7njq1hkg6p1jbxq7k7a5skghgh5z854-most-5.0.0a...
/nix/store/m7njq1hkg6p1jbxq7k7a5skghgh5z854-most-5.0.0a
```
