From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xapian_1_2_22: fix build
Date: Tue, 21 Aug 2018 10:03:13 +0000
Message-ID: <45424.c414621727@nixpkgs.nixlore.dev>
In-Reply-To: <45424@nixpkgs.nixlore.dev>
References: <45424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45424#issuecomment-414621727
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45424&attempt_id=892b4fc7-922f-4789-a02c-1bc149c9902c)

Attempted: xapian_1_2_22

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/l62jqcaca6xmi2xipy5z9z4gww7zvlqa-xapian-1.2.22-man
gzipping man pages under /nix/store/l62jqcaca6xmi2xipy5z9z4gww7zvlqa-xapian-1.2.22-man/share/man/
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/l62jqcaca6xmi2xipy5z9z4gww7zvlqa-xapian-1.2.22-man
checking for references to /build in /nix/store/l62jqcaca6xmi2xipy5z9z4gww7zvlqa-xapian-1.2.22-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/698zki2zgr5s30nnc3sxflvid0n3isbn-xapian-1.2.22-doc
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/698zki2zgr5s30nnc3sxflvid0n3isbn-xapian-1.2.22-doc
checking for references to /build in /nix/store/698zki2zgr5s30nnc3sxflvid0n3isbn-xapian-1.2.22-doc...
/nix/store/zfzx9zcd0dng3sivj8m2i4ik6wwp540l-xapian-1.2.22
```
