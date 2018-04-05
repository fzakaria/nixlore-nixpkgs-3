From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesos: fix on darwin by disabling java interface
Date: Thu, 05 Apr 2018 22:55:15 +0000
Message-ID: <38468.c379100530@nixpkgs.nixlore.dev>
In-Reply-To: <38468@nixpkgs.nixlore.dev>
References: <38468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38468#issuecomment-379100530
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38468&attempt_id=3f40d48a-064e-425e-b1e4-6cdde169f80f)

Attempted: leveldb, libevent, mesos

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/027vm7j7707p7q416a6xhkwdd3drp7l1-mesos-1.4.1/lib  /nix/store/027vm7j7707p7q416a6xhkwdd3drp7l1-mesos-1.4.1/libexec  /nix/store/027vm7j7707p7q416a6xhkwdd3drp7l1-mesos-1.4.1/bin
patching script interpreter paths in /nix/store/027vm7j7707p7q416a6xhkwdd3drp7l1-mesos-1.4.1
/nix/store/027vm7j7707p7q416a6xhkwdd3drp7l1-mesos-1.4.1/bin/mesos-cat: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
/nix/store/027vm7j7707p7q416a6xhkwdd3drp7l1-mesos-1.4.1/bin/mesos-ps: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
/nix/store/027vm7j7707p7q416a6xhkwdd3drp7l1-mesos-1.4.1/bin/mesos-scp: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
/nix/store/027vm7j7707p7q416a6xhkwdd3drp7l1-mesos-1.4.1/bin/mesos-tail: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
checking for references to /build in /nix/store/027vm7j7707p7q416a6xhkwdd3drp7l1-mesos-1.4.1...
/nix/store/nvjlw161xp5vjr1gv2w6qrbx2kv8k8bj-leveldb-1.18
/nix/store/qymvjh4pnc3jz8qjn4hr3zbcij5k8fcn-libevent-2.1.8
/nix/store/027vm7j7707p7q416a6xhkwdd3drp7l1-mesos-1.4.1
```
