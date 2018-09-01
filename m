From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbxml: move db62 to propagatedBuildInputs.
Date: Sat, 01 Sep 2018 14:09:18 +0000
Message-ID: <45878.c417862205@nixpkgs.nixlore.dev>
In-Reply-To: <45878@nixpkgs.nixlore.dev>
References: <45878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45878#issuecomment-417862205
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45878&attempt_id=9a23e035-a9f8-44dc-8941-91c9a589d8ea)

Attempted: dbxml

Partial log (click to expand)
```
shrinking /nix/store/fy7qzjxjzdpmrgqv6jc7g6yjs9xfm115-dbxml-6.1.4/bin/dbxml_load_container
shrinking /nix/store/fy7qzjxjzdpmrgqv6jc7g6yjs9xfm115-dbxml-6.1.4/bin/dbxml_load
shrinking /nix/store/fy7qzjxjzdpmrgqv6jc7g6yjs9xfm115-dbxml-6.1.4/bin/dbxml_dump
shrinking /nix/store/fy7qzjxjzdpmrgqv6jc7g6yjs9xfm115-dbxml-6.1.4/bin/dbxml
shrinking /nix/store/fy7qzjxjzdpmrgqv6jc7g6yjs9xfm115-dbxml-6.1.4/lib/libdbxml-6.1.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fy7qzjxjzdpmrgqv6jc7g6yjs9xfm115-dbxml-6.1.4/lib  /nix/store/fy7qzjxjzdpmrgqv6jc7g6yjs9xfm115-dbxml-6.1.4/bin
patching script interpreter paths in /nix/store/fy7qzjxjzdpmrgqv6jc7g6yjs9xfm115-dbxml-6.1.4
checking for references to /build in /nix/store/fy7qzjxjzdpmrgqv6jc7g6yjs9xfm115-dbxml-6.1.4...
/nix/store/fy7qzjxjzdpmrgqv6jc7g6yjs9xfm115-dbxml-6.1.4
```
