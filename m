From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcouchbase: 2.9.5 -> 2.10.0
Date: Sat, 27 Oct 2018 15:02:12 +0000
Message-ID: <49271.c433628138@nixpkgs.nixlore.dev>
In-Reply-To: <49271@nixpkgs.nixlore.dev>
References: <49271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49271#issuecomment-433628138
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49271&attempt_id=93584305-92bc-404f-b63e-cf99ee5dbdea)

Attempted: libcouchbase

Partial log (click to expand)
```
shrinking /nix/store/ifwlkx0rfqi0f5sb467qvxhzjbi55vvw-libcouchbase-2.10.0/bin/cbc-proxy
shrinking /nix/store/ifwlkx0rfqi0f5sb467qvxhzjbi55vvw-libcouchbase-2.10.0/bin/cbc-n1qlback
shrinking /nix/store/ifwlkx0rfqi0f5sb467qvxhzjbi55vvw-libcouchbase-2.10.0/bin/cbc
shrinking /nix/store/ifwlkx0rfqi0f5sb467qvxhzjbi55vvw-libcouchbase-2.10.0/bin/cbc-subdoc
gzipping man pages under /nix/store/ifwlkx0rfqi0f5sb467qvxhzjbi55vvw-libcouchbase-2.10.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ifwlkx0rfqi0f5sb467qvxhzjbi55vvw-libcouchbase-2.10.0/lib  /nix/store/ifwlkx0rfqi0f5sb467qvxhzjbi55vvw-libcouchbase-2.10.0/bin
patching script interpreter paths in /nix/store/ifwlkx0rfqi0f5sb467qvxhzjbi55vvw-libcouchbase-2.10.0
checking for references to /build in /nix/store/ifwlkx0rfqi0f5sb467qvxhzjbi55vvw-libcouchbase-2.10.0...
/nix/store/ifwlkx0rfqi0f5sb467qvxhzjbi55vvw-libcouchbase-2.10.0
```
