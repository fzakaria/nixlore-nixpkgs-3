From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] percona-xtrabackup: 2.4.9 -> 2.4.12
Date: Sun, 15 Jul 2018 19:03:19 +0000
Message-ID: <43413.c405110998@nixpkgs.nixlore.dev>
In-Reply-To: <43413@nixpkgs.nixlore.dev>
References: <43413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43413#issuecomment-405110998
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43413&attempt_id=2b895980-d863-439a-8312-c20ce331f41a)

Attempted: percona-xtrabackup

Partial log (click to expand)
```
shrinking /nix/store/wmvkpqkjfxv9xgcnh3x6g504i83a1chi-percona-xtrabackup-2.4.12/bin/xbcloud
shrinking /nix/store/wmvkpqkjfxv9xgcnh3x6g504i83a1chi-percona-xtrabackup-2.4.12/bin/xbcrypt
shrinking /nix/store/wmvkpqkjfxv9xgcnh3x6g504i83a1chi-percona-xtrabackup-2.4.12/bin/xbstream
shrinking /nix/store/wmvkpqkjfxv9xgcnh3x6g504i83a1chi-percona-xtrabackup-2.4.12/bin/xtrabackup
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wmvkpqkjfxv9xgcnh3x6g504i83a1chi-percona-xtrabackup-2.4.12/lib  /nix/store/wmvkpqkjfxv9xgcnh3x6g504i83a1chi-percona-xtrabackup-2.4.12/bin
patching script interpreter paths in /nix/store/wmvkpqkjfxv9xgcnh3x6g504i83a1chi-percona-xtrabackup-2.4.12
/nix/store/wmvkpqkjfxv9xgcnh3x6g504i83a1chi-percona-xtrabackup-2.4.12/bin/xbcloud_osenv: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/wmvkpqkjfxv9xgcnh3x6g504i83a1chi-percona-xtrabackup-2.4.12...
/nix/store/wmvkpqkjfxv9xgcnh3x6g504i83a1chi-percona-xtrabackup-2.4.12
```
