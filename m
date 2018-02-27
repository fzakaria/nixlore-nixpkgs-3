From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] log4cpp: 1.1.1 -> 1.1.3
Date: Tue, 27 Feb 2018 06:25:28 +0000
Message-ID: <35827.c368761162@nixpkgs.nixlore.dev>
In-Reply-To: <35827@nixpkgs.nixlore.dev>
References: <35827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35827#issuecomment-368761162
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35827&attempt_id=421cc205-274d-4cb9-b1cd-71cbb46cf8fb)

Partial log (click to expand)
```
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 log4cpp.m4 '/nix/store/ssj08m6avkxlz04nrn3p4f3nxggpmksj-log4cpp-1.1.3/share/aclocal'
test -z "/nix/store/ssj08m6avkxlz04nrn3p4f3nxggpmksj-log4cpp-1.1.3/lib/pkgconfig" || /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/mkdir -p "/nix/store/ssj08m6avkxlz04nrn3p4f3nxggpmksj-log4cpp-1.1.3/lib/pkgconfig"
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 log4cpp.pc '/nix/store/ssj08m6avkxlz04nrn3p4f3nxggpmksj-log4cpp-1.1.3/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-log4cpp-1.1.3.drv-0/log4cpp'
make[1]: Leaving directory '/private/tmp/nix-build-log4cpp-1.1.3.drv-0/log4cpp'
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ssj08m6avkxlz04nrn3p4f3nxggpmksj-log4cpp-1.1.3/lib  /nix/store/ssj08m6avkxlz04nrn3p4f3nxggpmksj-log4cpp-1.1.3/bin
patching script interpreter paths in /nix/store/ssj08m6avkxlz04nrn3p4f3nxggpmksj-log4cpp-1.1.3
/nix/store/ssj08m6avkxlz04nrn3p4f3nxggpmksj-log4cpp-1.1.3/bin/log4cpp-config: interpreter directive changed from " /bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
```
