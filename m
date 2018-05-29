From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mysql55: 5.5.58 -> 5.5.60; mysql57: 5.7.20 -> 5.7.22
Date: Tue, 29 May 2018 13:46:40 +0000
Message-ID: <41206.c392782439@nixpkgs.nixlore.dev>
In-Reply-To: <41206@nixpkgs.nixlore.dev>
References: <41206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41206#issuecomment-392782439
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41206&attempt_id=af522004-d4c6-40b7-9b7a-7e612b052684)

Attempted: mysql55, mysql57

Partial log (click to expand)
```
/nix/store/gs5lpid3s07q0q5i72bkny36bx2sw4vy-mysql-5.7.22/lib/libmysqlclient.20.dylib: fixing dylib
/nix/store/gs5lpid3s07q0q5i72bkny36bx2sw4vy-mysql-5.7.22/lib/libmysqlclient.20.dylib: fixing dylib
/nix/store/gs5lpid3s07q0q5i72bkny36bx2sw4vy-mysql-5.7.22/lib/libmysqlclient.20.dylib: fixing dylib
/nix/store/gs5lpid3s07q0q5i72bkny36bx2sw4vy-mysql-5.7.22/lib/libmysqlclient.20.dylib: fixing dylib
/nix/store/gs5lpid3s07q0q5i72bkny36bx2sw4vy-mysql-5.7.22/lib/libmysqlclient.20.dylib: fixing dylib
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/cc6ijz5l6xymyzd9dk6zr97lar2bn509-mysql-5.7.22-static/lib
patching script interpreter paths in /nix/store/cc6ijz5l6xymyzd9dk6zr97lar2bn509-mysql-5.7.22-static
/nix/store/ln9vav49mgh786f9i5smw294fyli1lnf-mysql-5.5.60
/nix/store/gs5lpid3s07q0q5i72bkny36bx2sw4vy-mysql-5.7.22
```
