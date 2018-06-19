From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smcroute: 2.4.0 -> 2.4.1
Date: Tue, 19 Jun 2018 06:24:54 +0000
Message-ID: <42209.c398288071@nixpkgs.nixlore.dev>
In-Reply-To: <42209@nixpkgs.nixlore.dev>
References: <42209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42209#issuecomment-398288071
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42209&attempt_id=7f53edd4-62b2-415a-8326-29b687297cb3)

Attempted: smcroute

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/zq73v347snpz93fs4v5kmz683wpxx7sa-smcroute-2.4.1
shrinking /nix/store/zq73v347snpz93fs4v5kmz683wpxx7sa-smcroute-2.4.1/sbin/smcroutectl
shrinking /nix/store/zq73v347snpz93fs4v5kmz683wpxx7sa-smcroute-2.4.1/sbin/smcrouted
gzipping man pages under /nix/store/zq73v347snpz93fs4v5kmz683wpxx7sa-smcroute-2.4.1/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zq73v347snpz93fs4v5kmz683wpxx7sa-smcroute-2.4.1/lib  /nix/store/zq73v347snpz93fs4v5kmz683wpxx7sa-smcroute-2.4.1/sbin
patching script interpreter paths in /nix/store/zq73v347snpz93fs4v5kmz683wpxx7sa-smcroute-2.4.1
checking for references to /build in /nix/store/zq73v347snpz93fs4v5kmz683wpxx7sa-smcroute-2.4.1...
moving /nix/store/zq73v347snpz93fs4v5kmz683wpxx7sa-smcroute-2.4.1/sbin/* to /nix/store/zq73v347snpz93fs4v5kmz683wpxx7sa-smcroute-2.4.1/bin
/nix/store/zq73v347snpz93fs4v5kmz683wpxx7sa-smcroute-2.4.1
```
