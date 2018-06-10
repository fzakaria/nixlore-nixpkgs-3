From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixcw : init at 3.5.1
Date: Sun, 10 Jun 2018 13:38:34 +0000
Message-ID: <41747.c396049780@nixpkgs.nixlore.dev>
In-Reply-To: <41747@nixpkgs.nixlore.dev>
References: <41747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41747#issuecomment-396049780
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41747&attempt_id=0193ff0d-986c-41ab-81f3-dfdfe75c75d3)

Attempted: unixcw

Partial log (click to expand)
```
shrinking /nix/store/z28slb8zadw796n7hmg7vx16a2sjzfmn-unixcw-3.5.1/bin/cwgen
shrinking /nix/store/z28slb8zadw796n7hmg7vx16a2sjzfmn-unixcw-3.5.1/bin/cw
shrinking /nix/store/z28slb8zadw796n7hmg7vx16a2sjzfmn-unixcw-3.5.1/lib/libcw.so.6.6.1
gzipping man pages under /nix/store/z28slb8zadw796n7hmg7vx16a2sjzfmn-unixcw-3.5.1/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z28slb8zadw796n7hmg7vx16a2sjzfmn-unixcw-3.5.1/lib  /nix/store/z28slb8zadw796n7hmg7vx16a2sjzfmn-unixcw-3.5.1/bin
patching script interpreter paths in /nix/store/z28slb8zadw796n7hmg7vx16a2sjzfmn-unixcw-3.5.1
checking for references to /build in /nix/store/z28slb8zadw796n7hmg7vx16a2sjzfmn-unixcw-3.5.1...
postPatchMkspecs
/nix/store/z28slb8zadw796n7hmg7vx16a2sjzfmn-unixcw-3.5.1
```
