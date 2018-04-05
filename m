From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesos: fix on darwin by disabling java interface
Date: Thu, 05 Apr 2018 15:02:09 +0000
Message-ID: <38468.c378967450@nixpkgs.nixlore.dev>
In-Reply-To: <38468@nixpkgs.nixlore.dev>
References: <38468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38468#issuecomment-378967450
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38468&attempt_id=9c98ecc3-0192-4669-b372-861aaaa402fd)

Attempted: mesos

Partial log (click to expand)
```
/private/tmp/nix-build-mesos-1.4.1.drv-0/mesos-1.4.1
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/frhgdz1r6ri22yx3mgc5asq0pyxrgxcm-mesos-1.4.1/lib  /nix/store/frhgdz1r6ri22yx3mgc5asq0pyxrgxcm-mesos-1.4.1/libexec  /nix/store/frhgdz1r6ri22yx3mgc5asq0pyxrgxcm-mesos-1.4.1/bin
patching script interpreter paths in /nix/store/frhgdz1r6ri22yx3mgc5asq0pyxrgxcm-mesos-1.4.1
/nix/store/frhgdz1r6ri22yx3mgc5asq0pyxrgxcm-mesos-1.4.1/bin/mesos-cat: interpreter directive changed from "/usr/bin/env python" to "/nix/store/fqsrb5whxc3w7cvvk4yw6z8pralx2q5l-python-2.7.14/bin/python"
/nix/store/frhgdz1r6ri22yx3mgc5asq0pyxrgxcm-mesos-1.4.1/bin/mesos-ps: interpreter directive changed from "/usr/bin/env python" to "/nix/store/fqsrb5whxc3w7cvvk4yw6z8pralx2q5l-python-2.7.14/bin/python"
/nix/store/frhgdz1r6ri22yx3mgc5asq0pyxrgxcm-mesos-1.4.1/bin/mesos-scp: interpreter directive changed from "/usr/bin/env python" to "/nix/store/fqsrb5whxc3w7cvvk4yw6z8pralx2q5l-python-2.7.14/bin/python"
/nix/store/frhgdz1r6ri22yx3mgc5asq0pyxrgxcm-mesos-1.4.1/bin/mesos-tail: interpreter directive changed from "/usr/bin/env python" to "/nix/store/fqsrb5whxc3w7cvvk4yw6z8pralx2q5l-python-2.7.14/bin/python"
/nix/store/frhgdz1r6ri22yx3mgc5asq0pyxrgxcm-mesos-1.4.1
```
