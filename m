From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbxml: move db62 to propagatedBuildInputs.
Date: Sat, 01 Sep 2018 14:04:07 +0000
Message-ID: <45878.c417861887@nixpkgs.nixlore.dev>
In-Reply-To: <45878@nixpkgs.nixlore.dev>
References: <45878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45878#issuecomment-417861887
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45878&attempt_id=6634ce19-dc5c-49f5-b78f-db1b424a4698)

Attempted: dbxml

Partial log (click to expand)
```
shrinking /nix/store/bljzg9kff1rwvci2jis0fld53kzlfnbd-dbxml-6.1.4/lib/libdbxml-6.1.so
shrinking /nix/store/bljzg9kff1rwvci2jis0fld53kzlfnbd-dbxml-6.1.4/bin/dbxml
shrinking /nix/store/bljzg9kff1rwvci2jis0fld53kzlfnbd-dbxml-6.1.4/bin/dbxml_load
shrinking /nix/store/bljzg9kff1rwvci2jis0fld53kzlfnbd-dbxml-6.1.4/bin/dbxml_load_container
shrinking /nix/store/bljzg9kff1rwvci2jis0fld53kzlfnbd-dbxml-6.1.4/bin/dbxml_dump
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bljzg9kff1rwvci2jis0fld53kzlfnbd-dbxml-6.1.4/lib  /nix/store/bljzg9kff1rwvci2jis0fld53kzlfnbd-dbxml-6.1.4/bin
patching script interpreter paths in /nix/store/bljzg9kff1rwvci2jis0fld53kzlfnbd-dbxml-6.1.4
checking for references to /build in /nix/store/bljzg9kff1rwvci2jis0fld53kzlfnbd-dbxml-6.1.4...
/nix/store/bljzg9kff1rwvci2jis0fld53kzlfnbd-dbxml-6.1.4
```
