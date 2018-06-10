From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.4.23 -> 0.4.24
Date: Sun, 10 Jun 2018 08:26:11 +0000
Message-ID: <41631.c396031007@nixpkgs.nixlore.dev>
In-Reply-To: <41631@nixpkgs.nixlore.dev>
References: <41631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41631#issuecomment-396031007
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41631&attempt_id=c3911320-c80f-4db1-9f38-2a961f7ce5cb)

Attempted: solc

Partial log (click to expand)
```
shrinking /nix/store/7rqba00j5d3s3ah6g8nq0p4drcrk2zch-solc-0.4.24/bin/solc
shrinking /nix/store/7rqba00j5d3s3ah6g8nq0p4drcrk2zch-solc-0.4.24/bin/lllc
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7rqba00j5d3s3ah6g8nq0p4drcrk2zch-solc-0.4.24/lib  /nix/store/7rqba00j5d3s3ah6g8nq0p4drcrk2zch-solc-0.4.24/bin
patching script interpreter paths in /nix/store/7rqba00j5d3s3ah6g8nq0p4drcrk2zch-solc-0.4.24
checking for references to /build in /nix/store/7rqba00j5d3s3ah6g8nq0p4drcrk2zch-solc-0.4.24...
shrinking RPATHs of ELF executables and libraries in /nix/store/995wx34sr55a9m3mh3knads23sf082r7-solc-0.4.24-dev
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/995wx34sr55a9m3mh3knads23sf082r7-solc-0.4.24-dev
checking for references to /build in /nix/store/995wx34sr55a9m3mh3knads23sf082r7-solc-0.4.24-dev...
```
