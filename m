From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s3backer: 1.4.3 -> 1.5.0
Date: Thu, 14 Jun 2018 04:21:31 +0000
Message-ID: <41959.c397166002@nixpkgs.nixlore.dev>
In-Reply-To: <41959@nixpkgs.nixlore.dev>
References: <41959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41959#issuecomment-397166002
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41959&attempt_id=6e86a78a-4ab1-411e-ac31-c424c069c6d7)

Attempted: s3backer

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6lsma6d012qscsg8r5gcigk58f1bs93j-s3backer-1.5.0
shrinking /nix/store/6lsma6d012qscsg8r5gcigk58f1bs93j-s3backer-1.5.0/bin/s3backer
gzipping man pages under /nix/store/6lsma6d012qscsg8r5gcigk58f1bs93j-s3backer-1.5.0/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6lsma6d012qscsg8r5gcigk58f1bs93j-s3backer-1.5.0/bin
patching script interpreter paths in /nix/store/6lsma6d012qscsg8r5gcigk58f1bs93j-s3backer-1.5.0
checking for references to /build in /nix/store/6lsma6d012qscsg8r5gcigk58f1bs93j-s3backer-1.5.0...
/nix/store/6lsma6d012qscsg8r5gcigk58f1bs93j-s3backer-1.5.0
```
