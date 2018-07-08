From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babeltrace: 1.5.5 -> 1.5.6
Date: Sun, 08 Jul 2018 11:22:27 +0000
Message-ID: <43214.c403280750@nixpkgs.nixlore.dev>
In-Reply-To: <43214@nixpkgs.nixlore.dev>
References: <43214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43214#issuecomment-403280750
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43214&attempt_id=67fc3862-47f5-45d4-978d-46d378334eb1)

Attempted: babeltrace

Partial log (click to expand)
```
shrinking /nix/store/7wblrddm60rkk95lzrqgqa1jx8gda487-babeltrace-1.5.6/lib/libbabeltrace-ctf-metadata.so.1.0.0
shrinking /nix/store/7wblrddm60rkk95lzrqgqa1jx8gda487-babeltrace-1.5.6/lib/libbabeltrace-ctf-text.so.1.0.0
shrinking /nix/store/7wblrddm60rkk95lzrqgqa1jx8gda487-babeltrace-1.5.6/lib/libbabeltrace-ctf.so.1.0.0
shrinking /nix/store/7wblrddm60rkk95lzrqgqa1jx8gda487-babeltrace-1.5.6/lib/libbabeltrace.so.1.0.0
gzipping man pages under /nix/store/7wblrddm60rkk95lzrqgqa1jx8gda487-babeltrace-1.5.6/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7wblrddm60rkk95lzrqgqa1jx8gda487-babeltrace-1.5.6/lib  /nix/store/7wblrddm60rkk95lzrqgqa1jx8gda487-babeltrace-1.5.6/bin
patching script interpreter paths in /nix/store/7wblrddm60rkk95lzrqgqa1jx8gda487-babeltrace-1.5.6
checking for references to /build in /nix/store/7wblrddm60rkk95lzrqgqa1jx8gda487-babeltrace-1.5.6...
/nix/store/7wblrddm60rkk95lzrqgqa1jx8gda487-babeltrace-1.5.6
```
