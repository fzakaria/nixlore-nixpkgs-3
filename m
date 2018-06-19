From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smemstat: 0.01.18 -> 0.02.00
Date: Tue, 19 Jun 2018 06:09:37 +0000
Message-ID: <42208.c398285211@nixpkgs.nixlore.dev>
In-Reply-To: <42208@nixpkgs.nixlore.dev>
References: <42208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42208#issuecomment-398285211
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42208&attempt_id=4f0e6d8f-3280-4a83-9fff-f2eb59361546)

Attempted: smemstat

Partial log (click to expand)
```
cp smemstat.8.gz /nix/store/sqv8c803pzfpnjy3rr3y5qnvndn5nl06-smemstat-0.02.00/usr/share/man/man8
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sqv8c803pzfpnjy3rr3y5qnvndn5nl06-smemstat-0.02.00
shrinking /nix/store/sqv8c803pzfpnjy3rr3y5qnvndn5nl06-smemstat-0.02.00/bin/smemstat
gzipping man pages under /nix/store/sqv8c803pzfpnjy3rr3y5qnvndn5nl06-smemstat-0.02.00/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sqv8c803pzfpnjy3rr3y5qnvndn5nl06-smemstat-0.02.00/bin
patching script interpreter paths in /nix/store/sqv8c803pzfpnjy3rr3y5qnvndn5nl06-smemstat-0.02.00
checking for references to /build in /nix/store/sqv8c803pzfpnjy3rr3y5qnvndn5nl06-smemstat-0.02.00...
/nix/store/sqv8c803pzfpnjy3rr3y5qnvndn5nl06-smemstat-0.02.00
```
