From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesos: fix on darwin by disabling java interface
Date: Thu, 05 Apr 2018 14:58:43 +0000
Message-ID: <38468.c378966193@nixpkgs.nixlore.dev>
In-Reply-To: <38468@nixpkgs.nixlore.dev>
References: <38468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38468#issuecomment-378966193
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38468&attempt_id=f33ad95c-f8b3-455f-9d23-5c2fe2f6a45e)

Attempted: mesos

Partial log (click to expand)
```
shrinking /nix/store/b6m2ifsyyn3psmmnxxyagacd9wsvp7jx-mesos-1.4.1/lib/libmesos-1.4.1.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/b6m2ifsyyn3psmmnxxyagacd9wsvp7jx-mesos-1.4.1/lib  /nix/store/b6m2ifsyyn3psmmnxxyagacd9wsvp7jx-mesos-1.4.1/libexec  /nix/store/b6m2ifsyyn3psmmnxxyagacd9wsvp7jx-mesos-1.4.1/bin
patching script interpreter paths in /nix/store/b6m2ifsyyn3psmmnxxyagacd9wsvp7jx-mesos-1.4.1
/nix/store/b6m2ifsyyn3psmmnxxyagacd9wsvp7jx-mesos-1.4.1/bin/mesos-ps: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
/nix/store/b6m2ifsyyn3psmmnxxyagacd9wsvp7jx-mesos-1.4.1/bin/mesos-cat: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
/nix/store/b6m2ifsyyn3psmmnxxyagacd9wsvp7jx-mesos-1.4.1/bin/mesos-scp: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
/nix/store/b6m2ifsyyn3psmmnxxyagacd9wsvp7jx-mesos-1.4.1/bin/mesos-tail: interpreter directive changed from "/usr/bin/env python" to "/nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python"
checking for references to /tmp/nix-build-mesos-1.4.1.drv-0 in /nix/store/b6m2ifsyyn3psmmnxxyagacd9wsvp7jx-mesos-1.4.1...
/nix/store/b6m2ifsyyn3psmmnxxyagacd9wsvp7jx-mesos-1.4.1
```
