From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql57: 5.7.23 -> 5.7.24
Date: Sat, 27 Oct 2018 07:27:48 +0000
Message-ID: <49221.c433598548@nixpkgs.nixlore.dev>
In-Reply-To: <49221@nixpkgs.nixlore.dev>
References: <49221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49221#issuecomment-433598548
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49221&attempt_id=d26beef1-a4c2-4a0f-b442-835cfba90baa)

Attempted: mysql57

Partial log (click to expand)
```
/nix/store/9wmxs4i7d8fifh7l32jkda8zm94mqgf3-mysql-5.7.24/bin/mysql_config: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/9wmxs4i7d8fifh7l32jkda8zm94mqgf3-mysql-5.7.24/share/mysql/mysql.server: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/9wmxs4i7d8fifh7l32jkda8zm94mqgf3-mysql-5.7.24/share/mysql/mysqld_multi.server: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/9wmxs4i7d8fifh7l32jkda8zm94mqgf3-mysql-5.7.24...
shrinking RPATHs of ELF executables and libraries in /nix/store/klgbypwv2yrjj02jrw1sqx41z63yqybp-mysql-5.7.24-static
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/klgbypwv2yrjj02jrw1sqx41z63yqybp-mysql-5.7.24-static/lib
patching script interpreter paths in /nix/store/klgbypwv2yrjj02jrw1sqx41z63yqybp-mysql-5.7.24-static
checking for references to /build in /nix/store/klgbypwv2yrjj02jrw1sqx41z63yqybp-mysql-5.7.24-static...
/nix/store/9wmxs4i7d8fifh7l32jkda8zm94mqgf3-mysql-5.7.24
```
