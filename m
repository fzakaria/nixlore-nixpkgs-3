From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslogng: 3.14.1 -> 3.15.1
Date: Mon, 07 May 2018 04:00:35 +0000
Message-ID: <40062.c386951345@nixpkgs.nixlore.dev>
In-Reply-To: <40062@nixpkgs.nixlore.dev>
References: <40062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40062#issuecomment-386951345
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40062&attempt_id=44216566-9397-4cb0-a984-0f34e83a3b91)

Attempted: syslogng

Partial log (click to expand)
```
/nix/store/dwmr0h5zbh22ijcwcsg74m301hg8hab9-syslog-ng-3.15.1/share/syslog-ng/tools/merge-grammar.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/dwmr0h5zbh22ijcwcsg74m301hg8hab9-syslog-ng-3.15.1/share/syslog-ng/tools/system-expand.sh: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/dwmr0h5zbh22ijcwcsg74m301hg8hab9-syslog-ng-3.15.1...
moving /nix/store/dwmr0h5zbh22ijcwcsg74m301hg8hab9-syslog-ng-3.15.1/sbin/* to /nix/store/dwmr0h5zbh22ijcwcsg74m301hg8hab9-syslog-ng-3.15.1/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/z2vwimbrafdwdpvqz145a5lxvgp60dk3-syslog-ng-3.15.1-man
gzipping man pages under /nix/store/z2vwimbrafdwdpvqz145a5lxvgp60dk3-syslog-ng-3.15.1-man/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/z2vwimbrafdwdpvqz145a5lxvgp60dk3-syslog-ng-3.15.1-man
checking for references to /build in /nix/store/z2vwimbrafdwdpvqz145a5lxvgp60dk3-syslog-ng-3.15.1-man...
/nix/store/dwmr0h5zbh22ijcwcsg74m301hg8hab9-syslog-ng-3.15.1
```
