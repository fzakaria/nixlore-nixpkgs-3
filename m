From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] znc: 1.6.5 -> 1.6.6
Date: Fri, 16 Mar 2018 03:51:08 +0000
Message-ID: <37146.c373595669@nixpkgs.nixlore.dev>
In-Reply-To: <37146@nixpkgs.nixlore.dev>
References: <37146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37146#issuecomment-373595669
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37146&attempt_id=531d3476-4d1c-45cd-ad49-c9c6faa65348)

Attempted: znc

Partial log (click to expand)
```

 If you need help with using ZNC, please visit our wiki at:
   http://znc.in
post-installation fixup
gzipping man pages under /nix/store/mygwdmndj9k6ikdwsbszk95821qffzhs-znc-1.6.6/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mygwdmndj9k6ikdwsbszk95821qffzhs-znc-1.6.6/lib  /nix/store/mygwdmndj9k6ikdwsbszk95821qffzhs-znc-1.6.6/bin
patching script interpreter paths in /nix/store/mygwdmndj9k6ikdwsbszk95821qffzhs-znc-1.6.6
/nix/store/mygwdmndj9k6ikdwsbszk95821qffzhs-znc-1.6.6/bin/znc-buildmod: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/mygwdmndj9k6ikdwsbszk95821qffzhs-znc-1.6.6
```
