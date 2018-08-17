From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krusader: 2.7.0 -> 2.7.1
Date: Fri, 17 Aug 2018 07:46:03 +0000
Message-ID: <45205.c413786047@nixpkgs.nixlore.dev>
In-Reply-To: <45205@nixpkgs.nixlore.dev>
References: <45205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45205#issuecomment-413786047
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45205&attempt_id=e96ddc83-6bd8-4843-8548-9aa2283f505d)

Attempted: krusader

Partial log (click to expand)
```
shrinking /nix/store/7bgridpqz317vl0s6ngbc10lmqww42n6-krusader-2.7.1/lib/qt-5.11/plugins/kio_iso.so
shrinking /nix/store/7bgridpqz317vl0s6ngbc10lmqww42n6-krusader-2.7.1/lib/qt-5.11/plugins/kio_krarc.so
shrinking /nix/store/7bgridpqz317vl0s6ngbc10lmqww42n6-krusader-2.7.1/bin/.krusader-wrapped
gzipping man pages under /nix/store/7bgridpqz317vl0s6ngbc10lmqww42n6-krusader-2.7.1/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7bgridpqz317vl0s6ngbc10lmqww42n6-krusader-2.7.1/lib  /nix/store/7bgridpqz317vl0s6ngbc10lmqww42n6-krusader-2.7.1/bin
patching script interpreter paths in /nix/store/7bgridpqz317vl0s6ngbc10lmqww42n6-krusader-2.7.1
checking for references to /build in /nix/store/7bgridpqz317vl0s6ngbc10lmqww42n6-krusader-2.7.1...
postPatchMkspecs
postPatchMkspecs
```
