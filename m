From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mysql55: 5.5.58 -> 5.5.60; mysql57: 5.7.20 -> 5.7.22
Date: Tue, 29 May 2018 12:40:59 +0000
Message-ID: <41206.c392761461@nixpkgs.nixlore.dev>
In-Reply-To: <41206@nixpkgs.nixlore.dev>
References: <41206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41206#issuecomment-392761461
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41206&attempt_id=217f3b04-8f58-4187-8ab2-976ec2f63309)

Attempted: mysql55, mysql57, libmysqlconnectorcpp

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9yp6chfvy3xx6b5aw3q0hgz2zifizx7q-libmysqlconnectorcpp-1.1.9
shrinking /nix/store/9yp6chfvy3xx6b5aw3q0hgz2zifizx7q-libmysqlconnectorcpp-1.1.9/lib/libmysqlcppconn.so.7.1.1.9
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9yp6chfvy3xx6b5aw3q0hgz2zifizx7q-libmysqlconnectorcpp-1.1.9/lib
patching script interpreter paths in /nix/store/9yp6chfvy3xx6b5aw3q0hgz2zifizx7q-libmysqlconnectorcpp-1.1.9
checking for references to /build in /nix/store/9yp6chfvy3xx6b5aw3q0hgz2zifizx7q-libmysqlconnectorcpp-1.1.9...
/nix/store/d72fzgp75malq2lb137hbfs42d7hhi0m-mysql-5.5.60
/nix/store/w4l9xrsdgqjl2qs8vq9wvk9l9qlly09h-mysql-5.7.22
/nix/store/9yp6chfvy3xx6b5aw3q0hgz2zifizx7q-libmysqlconnectorcpp-1.1.9
```
