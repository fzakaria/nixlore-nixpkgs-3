From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [18.09] powerdns: 4.1.4 -> 4.1.5 / pdns-recursor: 4.1.3 -> 4.1.7
Date: Sat, 10 Nov 2018 18:06:44 +0000
Message-ID: <50200.c437603962@nixpkgs.nixlore.dev>
In-Reply-To: <50200@nixpkgs.nixlore.dev>
References: <50200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50200#issuecomment-437603962
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50200&attempt_id=d716e55b-3192-48c3-996e-58bca10f7dba)

Attempted: pdns-recursor

The following builds were skipped because they don't evaluate on aarch64-linux: powerdns

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/a6z9w5h9zxp79pwzplxd4dxxkiiw0gqw-pdns-recursor-4.1.7
shrinking /nix/store/a6z9w5h9zxp79pwzplxd4dxxkiiw0gqw-pdns-recursor-4.1.7/sbin/pdns_recursor
shrinking /nix/store/a6z9w5h9zxp79pwzplxd4dxxkiiw0gqw-pdns-recursor-4.1.7/bin/rec_control
gzipping man pages under /nix/store/a6z9w5h9zxp79pwzplxd4dxxkiiw0gqw-pdns-recursor-4.1.7/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a6z9w5h9zxp79pwzplxd4dxxkiiw0gqw-pdns-recursor-4.1.7/bin  /nix/store/a6z9w5h9zxp79pwzplxd4dxxkiiw0gqw-pdns-recursor-4.1.7/sbin
patching script interpreter paths in /nix/store/a6z9w5h9zxp79pwzplxd4dxxkiiw0gqw-pdns-recursor-4.1.7
checking for references to /build in /nix/store/a6z9w5h9zxp79pwzplxd4dxxkiiw0gqw-pdns-recursor-4.1.7...
moving /nix/store/a6z9w5h9zxp79pwzplxd4dxxkiiw0gqw-pdns-recursor-4.1.7/sbin/* to /nix/store/a6z9w5h9zxp79pwzplxd4dxxkiiw0gqw-pdns-recursor-4.1.7/bin
/nix/store/a6z9w5h9zxp79pwzplxd4dxxkiiw0gqw-pdns-recursor-4.1.7
```
