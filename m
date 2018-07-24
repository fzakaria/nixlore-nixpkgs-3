From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbxml: init at 6.1.4
Date: Tue, 24 Jul 2018 14:37:39 +0000
Message-ID: <44048.c407430103@nixpkgs.nixlore.dev>
In-Reply-To: <44048@nixpkgs.nixlore.dev>
References: <44048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44048#issuecomment-407430103
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44048&attempt_id=bbb6428f-0246-4f40-b627-7eae0ea6b87a)

Attempted: dbxml

Partial log (click to expand)
```
shrinking /nix/store/vsqhh2i9f7lpz4x6b8ixlvy46w8s0zdw-dbxml-6.1.4/lib/libdbxml-6.1.so
shrinking /nix/store/vsqhh2i9f7lpz4x6b8ixlvy46w8s0zdw-dbxml-6.1.4/bin/dbxml
shrinking /nix/store/vsqhh2i9f7lpz4x6b8ixlvy46w8s0zdw-dbxml-6.1.4/bin/dbxml_load
shrinking /nix/store/vsqhh2i9f7lpz4x6b8ixlvy46w8s0zdw-dbxml-6.1.4/bin/dbxml_load_container
shrinking /nix/store/vsqhh2i9f7lpz4x6b8ixlvy46w8s0zdw-dbxml-6.1.4/bin/dbxml_dump
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vsqhh2i9f7lpz4x6b8ixlvy46w8s0zdw-dbxml-6.1.4/lib  /nix/store/vsqhh2i9f7lpz4x6b8ixlvy46w8s0zdw-dbxml-6.1.4/bin
patching script interpreter paths in /nix/store/vsqhh2i9f7lpz4x6b8ixlvy46w8s0zdw-dbxml-6.1.4
checking for references to /build in /nix/store/vsqhh2i9f7lpz4x6b8ixlvy46w8s0zdw-dbxml-6.1.4...
/nix/store/vsqhh2i9f7lpz4x6b8ixlvy46w8s0zdw-dbxml-6.1.4
```
