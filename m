From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corosync: 2.4.2 -> 2.4.3
Date: Mon, 26 Feb 2018 02:07:08 +0000
Message-ID: <35599.c368369859@nixpkgs.nixlore.dev>
In-Reply-To: <35599@nixpkgs.nixlore.dev>
References: <35599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35599#issuecomment-368369859
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35599&attempt_id=e7ea68cf-308a-4e98-b488-612a35091c0e)

Partial log (click to expand)
```
shrinking /nix/store/6ckc6n3pjhfa5ih73ip9vpsxai7hr8nn-corosync-2.4.3/lib/libcpg.so.4.1.0
shrinking /nix/store/6ckc6n3pjhfa5ih73ip9vpsxai7hr8nn-corosync-2.4.3/lib/libcorosync_common.so.4.0.0
gzipping man pages under /nix/store/6ckc6n3pjhfa5ih73ip9vpsxai7hr8nn-corosync-2.4.3/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6ckc6n3pjhfa5ih73ip9vpsxai7hr8nn-corosync-2.4.3/lib  /nix/store/6ckc6n3pjhfa5ih73ip9vpsxai7hr8nn-corosync-2.4.3/bin  /nix/store/6ckc6n3pjhfa5ih73ip9vpsxai7hr8nn-corosync-2.4.3/sbin
patching script interpreter paths in /nix/store/6ckc6n3pjhfa5ih73ip9vpsxai7hr8nn-corosync-2.4.3
/nix/store/6ckc6n3pjhfa5ih73ip9vpsxai7hr8nn-corosync-2.4.3/bin/.corosync-blackbox-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/6ckc6n3pjhfa5ih73ip9vpsxai7hr8nn-corosync-2.4.3...
moving /nix/store/6ckc6n3pjhfa5ih73ip9vpsxai7hr8nn-corosync-2.4.3/sbin/* to /nix/store/6ckc6n3pjhfa5ih73ip9vpsxai7hr8nn-corosync-2.4.3/bin
/nix/store/6ckc6n3pjhfa5ih73ip9vpsxai7hr8nn-corosync-2.4.3
```
