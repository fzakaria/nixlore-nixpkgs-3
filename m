From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnfs: 2.0.0 -> 3.0.0
Date: Wed, 04 Jul 2018 06:28:15 +0000
Message-ID: <42996.c402376765@nixpkgs.nixlore.dev>
In-Reply-To: <42996@nixpkgs.nixlore.dev>
References: <42996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42996#issuecomment-402376765
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42996&attempt_id=841146f8-9b72-4e66-90d0-ec54679bd3a5)

Attempted: libnfs

Partial log (click to expand)
```
                             (int)(total - pdu->written), MSG_NOSIGNAL);
                                                          ^
1 error generated.
make[2]: *** [Makefile:558: libnfs_la-socket.lo] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-libnfs-3.0.0.drv-0/source/lib'
make[1]: *** [Makefile:462: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-libnfs-3.0.0.drv-0/source'
make: *** [Makefile:371: all] Error 2
builder for '/nix/store/fskrnrksxlhgjkrg2xqfw5vvcbah51i1-libnfs-3.0.0.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/fskrnrksxlhgjkrg2xqfw5vvcbah51i1-libnfs-3.0.0.drv' failed
```
