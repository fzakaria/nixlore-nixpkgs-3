From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrony: 3.3 -> 3.4
Date: Fri, 21 Sep 2018 00:57:23 +0000
Message-ID: <47089.c423380171@nixpkgs.nixlore.dev>
In-Reply-To: <47089@nixpkgs.nixlore.dev>
References: <47089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47089#issuecomment-423380171
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47089&attempt_id=bb3e31dd-9b6f-42ce-98b5-fa524ca494ca)

Attempted: chrony

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/k18fr0ywi000bhw6wznyvljdlvawhb9y-chrony-3.4
shrinking /nix/store/k18fr0ywi000bhw6wznyvljdlvawhb9y-chrony-3.4/bin/chronyc
shrinking /nix/store/k18fr0ywi000bhw6wznyvljdlvawhb9y-chrony-3.4/sbin/chronyd
gzipping man pages under /nix/store/k18fr0ywi000bhw6wznyvljdlvawhb9y-chrony-3.4/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k18fr0ywi000bhw6wznyvljdlvawhb9y-chrony-3.4/bin  /nix/store/k18fr0ywi000bhw6wznyvljdlvawhb9y-chrony-3.4/sbin
patching script interpreter paths in /nix/store/k18fr0ywi000bhw6wznyvljdlvawhb9y-chrony-3.4
checking for references to /build in /nix/store/k18fr0ywi000bhw6wznyvljdlvawhb9y-chrony-3.4...
moving /nix/store/k18fr0ywi000bhw6wznyvljdlvawhb9y-chrony-3.4/sbin/* to /nix/store/k18fr0ywi000bhw6wznyvljdlvawhb9y-chrony-3.4/bin
/nix/store/k18fr0ywi000bhw6wznyvljdlvawhb9y-chrony-3.4
```
