From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesos: fix on darwin by disabling java interface
Date: Thu, 05 Apr 2018 22:23:13 +0000
Message-ID: <38468.c379094644@nixpkgs.nixlore.dev>
In-Reply-To: <38468@nixpkgs.nixlore.dev>
References: <38468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38468#issuecomment-379094644
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38468&attempt_id=ec3f9ea3-69d4-4563-9ac8-c47c21a68c05)

Attempted: leveldb, libevent, mesos

Partial log (click to expand)
```
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9qaw25bizh3595z6bw8gqrbs3j3r0lp2-mesos-1.4.1/lib  /nix/store/9qaw25bizh3595z6bw8gqrbs3j3r0lp2-mesos-1.4.1/libexec  /nix/store/9qaw25bizh3595z6bw8gqrbs3j3r0lp2-mesos-1.4.1/bin
patching script interpreter paths in /nix/store/9qaw25bizh3595z6bw8gqrbs3j3r0lp2-mesos-1.4.1
/nix/store/9qaw25bizh3595z6bw8gqrbs3j3r0lp2-mesos-1.4.1/bin/mesos-cat: interpreter directive changed from "/usr/bin/env python" to "/nix/store/fqsrb5whxc3w7cvvk4yw6z8pralx2q5l-python-2.7.14/bin/python"
/nix/store/9qaw25bizh3595z6bw8gqrbs3j3r0lp2-mesos-1.4.1/bin/mesos-ps: interpreter directive changed from "/usr/bin/env python" to "/nix/store/fqsrb5whxc3w7cvvk4yw6z8pralx2q5l-python-2.7.14/bin/python"
/nix/store/9qaw25bizh3595z6bw8gqrbs3j3r0lp2-mesos-1.4.1/bin/mesos-scp: interpreter directive changed from "/usr/bin/env python" to "/nix/store/fqsrb5whxc3w7cvvk4yw6z8pralx2q5l-python-2.7.14/bin/python"
/nix/store/9qaw25bizh3595z6bw8gqrbs3j3r0lp2-mesos-1.4.1/bin/mesos-tail: interpreter directive changed from "/usr/bin/env python" to "/nix/store/fqsrb5whxc3w7cvvk4yw6z8pralx2q5l-python-2.7.14/bin/python"
/nix/store/q97g87rch4yi647p7s6q5iafg4fxc6cc-leveldb-1.18
/nix/store/4br49da251zmwpd3drdpzz2rfx87r20c-libevent-2.1.8
/nix/store/9qaw25bizh3595z6bw8gqrbs3j3r0lp2-mesos-1.4.1
```
