From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spl, zfs: 0.7.8 -> 0.7.9, unstable to latest
Date: Mon, 28 May 2018 19:33:33 +0000
Message-ID: <41093.c392591695@nixpkgs.nixlore.dev>
In-Reply-To: <41093@nixpkgs.nixlore.dev>
References: <41093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41093#issuecomment-392591695
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41093&attempt_id=0118eb5e-6843-48e7-8f2e-7e52a07cfb92)

Attempted: linuxPackages.spl, linuxPackages.splUnstable

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xsjxjayz5c0klhk4ydin7hphwkfz74bs-spl-0.7.9-4.14.44
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xsjxjayz5c0klhk4ydin7hphwkfz74bs-spl-0.7.9-4.14.44/lib  /nix/store/xsjxjayz5c0klhk4ydin7hphwkfz74bs-spl-0.7.9-4.14.44/libexec
patching script interpreter paths in /nix/store/xsjxjayz5c0klhk4ydin7hphwkfz74bs-spl-0.7.9-4.14.44
checking for references to /build in /nix/store/xsjxjayz5c0klhk4ydin7hphwkfz74bs-spl-0.7.9-4.14.44...
/nix/store/xsjxjayz5c0klhk4ydin7hphwkfz74bs-spl-0.7.9-4.14.44
/nix/store/i9j83y1gzsybz0x7xgkfkh72mmvm4249-spl-2018-05-07-4.14.44
```
