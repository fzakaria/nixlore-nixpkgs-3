From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdds: 1.2.2 -> 1.3.1
Date: Fri, 23 Mar 2018 00:04:26 +0000
Message-ID: <37675.c375496992@nixpkgs.nixlore.dev>
In-Reply-To: <37675@nixpkgs.nixlore.dev>
References: <37675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37675#issuecomment-375496992
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37675&attempt_id=0063f77a-2c0c-4a02-85c9-248c2680248b)

Attempted: mdds

Partial log (click to expand)
```
 /nix/store/qrxs7sabhqcr3j9ai0j0cp58zfnny0jz-coreutils-8.29/bin/install -c -m 644 misc/mdds-1.2.pc '/nix/store/1jh7ran6gm77rksnm74kix37b44b1ni9-mdds-1.3.1/share/pkgconfig'
make[2]: Leaving directory '/tmp/nix-build-mdds-1.3.1.drv-0/mdds-1.3.1'
make[1]: Leaving directory '/tmp/nix-build-mdds-1.3.1.drv-0/mdds-1.3.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1jh7ran6gm77rksnm74kix37b44b1ni9-mdds-1.3.1
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1jh7ran6gm77rksnm74kix37b44b1ni9-mdds-1.3.1/lib
patching script interpreter paths in /nix/store/1jh7ran6gm77rksnm74kix37b44b1ni9-mdds-1.3.1
checking for references to /tmp/nix-build-mdds-1.3.1.drv-0 in /nix/store/1jh7ran6gm77rksnm74kix37b44b1ni9-mdds-1.3.1...
/nix/store/1jh7ran6gm77rksnm74kix37b44b1ni9-mdds-1.3.1
```
