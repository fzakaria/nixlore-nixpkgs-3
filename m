From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ginac: 1.7.2 -> 1.7.4
Date: Thu, 08 Mar 2018 16:50:26 +0000
Message-ID: <36537.c371548297@nixpkgs.nixlore.dev>
In-Reply-To: <36537@nixpkgs.nixlore.dev>
References: <36537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36537#issuecomment-371548297
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36537&attempt_id=5ef09a36-acde-4941-9a63-2a5f51876f05)

Partial log (click to expand)
```
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 ginac.pc '/nix/store/5dr0m8jy38nkrzqwxj7irwcsq1qgjarf-ginac-1.7.4/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-ginac-1.7.4.drv-0/ginac-1.7.4'
make[1]: Leaving directory '/private/tmp/nix-build-ginac-1.7.4.drv-0/ginac-1.7.4'
post-installation fixup
gzipping man pages under /nix/store/5dr0m8jy38nkrzqwxj7irwcsq1qgjarf-ginac-1.7.4/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5dr0m8jy38nkrzqwxj7irwcsq1qgjarf-ginac-1.7.4/lib  /nix/store/5dr0m8jy38nkrzqwxj7irwcsq1qgjarf-ginac-1.7.4/libexec  /nix/store/5dr0m8jy38nkrzqwxj7irwcsq1qgjarf-ginac-1.7.4/bin
patching script interpreter paths in /nix/store/5dr0m8jy38nkrzqwxj7irwcsq1qgjarf-ginac-1.7.4
/nix/store/5dr0m8jy38nkrzqwxj7irwcsq1qgjarf-ginac-1.7.4/libexec/ginac-excompiler: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/5dr0m8jy38nkrzqwxj7irwcsq1qgjarf-ginac-1.7.4
```
