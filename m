From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler_utils: 0.65.0 -> 0.66.0
Date: Sat, 23 Jun 2018 20:44:56 +0000
Message-ID: <42460.c399709624@nixpkgs.nixlore.dev>
In-Reply-To: <42460@nixpkgs.nixlore.dev>
References: <42460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42460#issuecomment-399709624
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42460&attempt_id=5e5e3a08-3b4a-4b19-aefe-0be331afa260)

Attempted: poppler_utils

Partial log (click to expand)
```
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fbianv5nlkz71g3q79k6yiq6qzjakj2w-poppler-utils-0.66.0/lib  /nix/store/fbianv5nlkz71g3q79k6yiq6qzjakj2w-poppler-utils-0.66.0/bin
patching script interpreter paths in /nix/store/fbianv5nlkz71g3q79k6yiq6qzjakj2w-poppler-utils-0.66.0
checking for references to /build in /nix/store/fbianv5nlkz71g3q79k6yiq6qzjakj2w-poppler-utils-0.66.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/fv6vv8hns4lyfd27hpbhjc0d6xnjrgmg-poppler-utils-0.66.0-dev
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fv6vv8hns4lyfd27hpbhjc0d6xnjrgmg-poppler-utils-0.66.0-dev/lib
patching script interpreter paths in /nix/store/fv6vv8hns4lyfd27hpbhjc0d6xnjrgmg-poppler-utils-0.66.0-dev
checking for references to /build in /nix/store/fv6vv8hns4lyfd27hpbhjc0d6xnjrgmg-poppler-utils-0.66.0-dev...
/nix/store/fbianv5nlkz71g3q79k6yiq6qzjakj2w-poppler-utils-0.66.0
```
