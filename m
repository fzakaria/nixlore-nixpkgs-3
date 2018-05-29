From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mysql55: 5.5.58 -> 5.5.60; mysql57: 5.7.20 -> 5.7.22
Date: Tue, 29 May 2018 13:23:36 +0000
Message-ID: <41206.c392774498@nixpkgs.nixlore.dev>
In-Reply-To: <41206@nixpkgs.nixlore.dev>
References: <41206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41206#issuecomment-392774498
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41206&attempt_id=bb039a90-6ed2-410d-96db-9bda727e3ec4)

Attempted: mysql55, mysql57, libmysqlconnectorcpp

Partial log (click to expand)
```
-- Installing: /nix/store/lyb8pgnf7zmvbqgf7gvgnl978kiy8vv7-libmysqlconnectorcpp-1.1.9/include/mysql_connection.h
-- Installing: /nix/store/lyb8pgnf7zmvbqgf7gvgnl978kiy8vv7-libmysqlconnectorcpp-1.1.9/include/mysql_driver.h
-- Installing: /nix/store/lyb8pgnf7zmvbqgf7gvgnl978kiy8vv7-libmysqlconnectorcpp-1.1.9/include/mysql_error.h
post-installation fixup
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lyb8pgnf7zmvbqgf7gvgnl978kiy8vv7-libmysqlconnectorcpp-1.1.9/lib
patching script interpreter paths in /nix/store/lyb8pgnf7zmvbqgf7gvgnl978kiy8vv7-libmysqlconnectorcpp-1.1.9
/nix/store/ln9vav49mgh786f9i5smw294fyli1lnf-mysql-5.5.60
/nix/store/gs5lpid3s07q0q5i72bkny36bx2sw4vy-mysql-5.7.22
/nix/store/lyb8pgnf7zmvbqgf7gvgnl978kiy8vv7-libmysqlconnectorcpp-1.1.9
```
