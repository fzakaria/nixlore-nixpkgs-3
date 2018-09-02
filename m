From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: Add terminfo attr
Date: Sun, 02 Sep 2018 19:06:03 +0000
Message-ID: <45953.c417952817@nixpkgs.nixlore.dev>
In-Reply-To: <45953@nixpkgs.nixlore.dev>
References: <45953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45953#issuecomment-417952817
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45953&attempt_id=76803d0e-4500-4369-8533-ef78cf752bc5)

Attempted: kitty

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vx4g5iaik4cdahpq7ql1hrmxvndbhw7p-kitty-0.11.3/lib  /nix/store/vx4g5iaik4cdahpq7ql1hrmxvndbhw7p-kitty-0.11.3/bin
patching script interpreter paths in /nix/store/vx4g5iaik4cdahpq7ql1hrmxvndbhw7p-kitty-0.11.3
/nix/store/vx4g5iaik4cdahpq7ql1hrmxvndbhw7p-kitty-0.11.3/lib/kitty/kitty/launcher/kitty: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/vx4g5iaik4cdahpq7ql1hrmxvndbhw7p-kitty-0.11.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/y1jd3g1137gaxc2yi0lbfvh8xsb1lp8l-kitty-0.11.3-terminfo
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/y1jd3g1137gaxc2yi0lbfvh8xsb1lp8l-kitty-0.11.3-terminfo
checking for references to /build in /nix/store/y1jd3g1137gaxc2yi0lbfvh8xsb1lp8l-kitty-0.11.3-terminfo...
/nix/store/vx4g5iaik4cdahpq7ql1hrmxvndbhw7p-kitty-0.11.3
```
