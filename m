From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clib: 1.8.0 -> 1.8.1
Date: Fri, 07 Sep 2018 08:31:20 +0000
Message-ID: <46292.c419364789@nixpkgs.nixlore.dev>
In-Reply-To: <46292@nixpkgs.nixlore.dev>
References: <46292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46292#issuecomment-419364789
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46292&attempt_id=3554fde7-0f39-4b8f-8fe1-963f40186fc6)

Attempted: clib

Partial log (click to expand)
```
clang -std=c99 -Ideps -Wall -Wno-unused-function -U__STRICT_ANSI__ -I/nix/store/15l4w4zb9bnhk83z428dh2mk5c11gqqz-curl-7.61.0-dev/include -o clib-search src/clib-search.c deps/occurrences/occurrences.o deps/console-colors/console-colors.o deps/strdup/strdup.o deps/str-ends-with/str-ends-with.o deps/clib-package/clib-package.o deps/substr/substr.o deps/str-starts-with/str-starts-with.o deps/commander/commander.o deps/str-replace/str-replace.o deps/parse-repo/parse-repo.o deps/str-concat/str-concat.o deps/str-flatten/str-flatten.o deps/tempdir/tempdir.o deps/parson/parson.o deps/trim/trim.o deps/asprintf/asprintf.o deps/http-get/http-get.o deps/gumbo-get-elements-by-tag-name/get-elements-by-tag-name.o deps/list/list_iterator.o deps/list/list_node.o deps/list/list.o deps/path-normalize/path-normalize.o deps/path-join/path-join.o deps/gumbo-parser/tokenizer.o deps/gumbo-parser/string_buffer.o deps/gumbo-parser/vector.o deps/gumbo-parser/char_ref.o deps/gumbo-parser/utf8.o deps/gumbo-parser/tag.o deps/gumbo-parser/util.o deps/gumbo-parser/string_piece.o deps/gumbo-parser/error.o deps/gumbo-parser/attribute.o deps/gumbo-parser/parser.o deps/case/case.o deps/gumbo-get-element-by-id/get-element-by-id.o deps/fs/fs.o deps/wildcardcmp/wildcardcmp.o deps/which/which.o deps/wiki-registry/wiki-registry.o deps/mkdirp/mkdirp.o deps/debug/debug.o deps/gumbo-text-content/gumbo-text-content.o -L/nix/store/ii27lrc3r7rz8f2wfxnn22rm2fqk6h9a-curl-7.61.0/lib -lcurl -lnghttp2 -lssh2 -lssh2 -lssl -lcrypto -lssl -lcrypto -lgssapi_krb5 -lresolv -lz
installing
install flags: SHELL=/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash PREFIX=\$\(out\) install
mkdir -p /nix/store/9qikhlj7ssy13yrkzarp41zi8vj2nqvq-clib-1.8.1/bin
cp -f clib /nix/store/9qikhlj7ssy13yrkzarp41zi8vj2nqvq-clib-1.8.1/bin/clib;  cp -f clib-install /nix/store/9qikhlj7ssy13yrkzarp41zi8vj2nqvq-clib-1.8.1/bin/clib-install;  cp -f clib-search /nix/store/9qikhlj7ssy13yrkzarp41zi8vj2nqvq-clib-1.8.1/bin/clib-search;
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9qikhlj7ssy13yrkzarp41zi8vj2nqvq-clib-1.8.1/bin
patching script interpreter paths in /nix/store/9qikhlj7ssy13yrkzarp41zi8vj2nqvq-clib-1.8.1
/nix/store/9qikhlj7ssy13yrkzarp41zi8vj2nqvq-clib-1.8.1
```
