From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdwarf: 20170709 -> 20180129
Date: Sun, 11 Mar 2018 15:50:21 +0000
Message-ID: <36606.c372125384@nixpkgs.nixlore.dev>
In-Reply-To: <36606@nixpkgs.nixlore.dev>
References: <36606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36606#issuecomment-372125384
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36606&attempt_id=9c966cb7-dc4d-4a41-8854-4799ca5445d2)

Attempted: dwarfdump

Partial log (click to expand)
```
gcc   -g -O2 -I. -I. -I../libdwarf -I./../libdwarf   -DCONFPREFIX=/nix/store/n4j7pdgh962hw91n0pz911bj7a9j8d85-dwarfdump-20180129/lib  -o dwarfdump addrmap.o checkutil.o dwarfdump.o dwconf.o esb.o glflags.o helpertree.o macrocheck.o print_abbrevs.o print_aranges.o print_debugfission.o print_die.o print_dnames.o print_frames.o print_gdbindex.o print_lines.o print_locs.o print_macro.o print_macros.o print_pubnames.o print_ranges.o print_reloc.o print_sections.o print_section_groups.o print_static_funcs.o print_static_vars.o print_strings.o print_types.o print_weaknames.o sanitized.o section_bitmaps.o strstrnocase.o uri.o common.o makename.o naming.o dwgetopt.o dwarf_tsearchbal.o     -L../libdwarf -ldwarf -lelf
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n4j7pdgh962hw91n0pz911bj7a9j8d85-dwarfdump-20180129
shrinking /nix/store/n4j7pdgh962hw91n0pz911bj7a9j8d85-dwarfdump-20180129/bin/dwarfdump
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/n4j7pdgh962hw91n0pz911bj7a9j8d85-dwarfdump-20180129/bin
patching script interpreter paths in /nix/store/n4j7pdgh962hw91n0pz911bj7a9j8d85-dwarfdump-20180129
checking for references to /build in /nix/store/n4j7pdgh962hw91n0pz911bj7a9j8d85-dwarfdump-20180129...
/nix/store/n4j7pdgh962hw91n0pz911bj7a9j8d85-dwarfdump-20180129
```
